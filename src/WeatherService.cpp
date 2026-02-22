//
// Created by chris on 2/21/26.
//

#include "WeatherService.h"
#include <QNetworkRequest>
#include <QJsonDocument>
#include <QJsonObject>
#include <QUrl>
#include <QUrlQuery>

WeatherService::WeatherService(QObject *parent)
    : QObject(parent)
{
    connect(&m_network, &QNetworkAccessManager::finished,
            this, &WeatherService::onReplyFinished);

    // Refresh every 10 minutes
    m_refreshTimer.setInterval(600000);
    connect(&m_refreshTimer, &QTimer::timeout, this, &WeatherService::fetchWeather);
    m_refreshTimer.start();

    // Initial fetch
    fetchWeather();
}

void WeatherService::setLatitude(double lat)
{
    if (qFuzzyCompare(m_latitude, lat)) return;
    m_latitude = lat;
    emit locationChanged();
    fetchWeather();
}

void WeatherService::setLongitude(double lon)
{
    if (qFuzzyCompare(m_longitude, lon)) return;
    m_longitude = lon;
    emit locationChanged();
    fetchWeather();
}

void WeatherService::refresh()
{
    fetchWeather();
}

void WeatherService::fetchWeather()
{
    QUrl url("https://api.open-meteo.com/v1/forecast");
    QUrlQuery query;
    query.addQueryItem("latitude", QString::number(m_latitude, 'f', 4));
    query.addQueryItem("longitude", QString::number(m_longitude, 'f', 4));
    query.addQueryItem("current",
        "temperature_2m,relative_humidity_2m,weather_code,"
        "wind_speed_10m,wind_direction_10m,apparent_temperature,is_day");
    query.addQueryItem("temperature_unit", "fahrenheit");
    query.addQueryItem("wind_speed_unit", "mph");
    query.addQueryItem("timezone", "America/New_York");
    url.setQuery(query);

    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::UserAgentHeader, "RangerInfotainment/0.1");

    m_loading = true;
    emit loadingChanged();
    m_hasError = false;
    emit errorChanged();

    m_network.get(request);
}

void WeatherService::onReplyFinished(QNetworkReply *reply)
{
    reply->deleteLater();
    m_loading = false;
    emit loadingChanged();

    if (reply->error() != QNetworkReply::NoError) {
        qWarning() << "Weather fetch failed:" << reply->errorString();
        m_hasError = true;
        emit errorChanged();
        return;
    }

    QByteArray data = reply->readAll();
    QJsonDocument doc = QJsonDocument::fromJson(data);

    if (!doc.isObject()) {
        qWarning() << "Weather response is not valid JSON";
        m_hasError = true;
        emit errorChanged();
        return;
    }

    QJsonObject root = doc.object();
    QJsonObject current = root["current"].toObject();

    m_temperature = current["temperature_2m"].toDouble();
    m_feelsLike = current["apparent_temperature"].toDouble();
    m_humidity = current["relative_humidity_2m"].toInt();
    m_windSpeed = current["wind_speed_10m"].toDouble();
    m_windDirection = current["wind_direction_10m"].toInt();
    m_weatherCode = current["weather_code"].toInt();
    m_isDay = current["is_day"].toInt() == 1;
    m_description = descriptionFromCode(m_weatherCode);
    m_iconName = iconFromCode(m_weatherCode);

    qDebug() << "Weather updated:" << m_temperature << "°F," << m_description;
    emit weatherUpdated();
}

QString WeatherService::descriptionFromCode(int code) const
{
    switch (code) {
        case 0:  return "Clear";
        case 1:  return "Mostly Clear";
        case 2:  return "Partly Cloudy";
        case 3:  return "Overcast";
        case 45: case 48: return "Foggy";
        case 51: case 53: case 55: return "Drizzle";
        case 56: case 57: return "Freezing Drizzle";
        case 61: return "Light Rain";
        case 63: return "Rain";
        case 65: return "Heavy Rain";
        case 66: case 67: return "Freezing Rain";
        case 71: return "Light Snow";
        case 73: return "Snow";
        case 75: return "Heavy Snow";
        case 77: return "Snow Grains";
        case 80: case 81: case 82: return "Showers";
        case 85: case 86: return "Snow Showers";
        case 95: return "Thunderstorm";
        case 96: case 99: return "Thunderstorm w/ Hail";
        default: return "Unknown";
    }
}

QString WeatherService::iconFromCode(int code) const
{
    QString prefix = m_isDay ? "day/" : "night/";
    if (code == 0) return prefix + "Clear.qml";
    if (code <= 3)  return prefix + "Cloudy.qml";
    if (code <= 48) return prefix + "Fog.qml";
    if (code <= 57) return prefix + "Drizzle.qml";
    if (code <= 67) return prefix + "Rain.qml";
    if (code <= 77) return prefix + "Snow.qml";
    if (code <= 82) return prefix + "Showers.qml";
    if (code <= 86) return prefix + "SnowShowers.qml";
    if (code >= 95) return prefix + "Thunderstorm.qml";
    return prefix + "unknown.qml";
}