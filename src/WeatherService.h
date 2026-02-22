//
// Created by chris on 2/21/26.
//
#pragma once

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QTimer>
#include <QQmlEngine>

class WeatherService : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    // Location
    Q_PROPERTY(double latitude READ latitude WRITE setLatitude NOTIFY locationChanged)
    Q_PROPERTY(double longitude READ longitude WRITE setLongitude NOTIFY locationChanged)

    // Current conditions
    Q_PROPERTY(double temperature READ temperature NOTIFY weatherUpdated)
    Q_PROPERTY(double feelsLike READ feelsLike NOTIFY weatherUpdated)
    Q_PROPERTY(int humidity READ humidity NOTIFY weatherUpdated)
    Q_PROPERTY(double windSpeed READ windSpeed NOTIFY weatherUpdated)
    Q_PROPERTY(int windDirection READ windDirection NOTIFY weatherUpdated)
    Q_PROPERTY(int weatherCode READ weatherCode NOTIFY weatherUpdated)
    Q_PROPERTY(QString description READ description NOTIFY weatherUpdated)
    Q_PROPERTY(QString iconName READ iconName NOTIFY weatherUpdated)
    Q_PROPERTY(bool isDay READ isDay NOTIFY weatherUpdated)

    // Status
    Q_PROPERTY(bool loading READ loading NOTIFY loadingChanged)
    Q_PROPERTY(bool hasError READ hasError NOTIFY errorChanged)

public:
    explicit WeatherService(QObject *parent = nullptr);

    // Location
    double latitude() const { return m_latitude; }
    double longitude() const { return m_longitude; }
    void setLatitude(double lat);
    void setLongitude(double lon);

    // Current conditions
    double temperature() const { return m_temperature; }
    double feelsLike() const { return m_feelsLike; }
    int humidity() const { return m_humidity; }
    double windSpeed() const { return m_windSpeed; }
    int windDirection() const { return m_windDirection; }
    int weatherCode() const { return m_weatherCode; }
    QString description() const { return m_description; }
    QString iconName() const { return m_iconName; }
    bool isDay() const { return m_isDay; }

    // Status
    bool loading() const { return m_loading; }
    bool hasError() const { return m_hasError; }

    Q_INVOKABLE void refresh();

signals:
    void locationChanged();
    void weatherUpdated();
    void loadingChanged();
    void errorChanged();

private slots:
    void onReplyFinished(QNetworkReply *reply);

private:
    void fetchWeather();
    QString descriptionFromCode(int code) const;
    QString iconFromCode(int code) const;

    QNetworkAccessManager m_network;
    QTimer m_refreshTimer;

    // Location - default Macon, GA
    double m_latitude = 32.84;
    double m_longitude = -83.63;

    // Weather data
    double m_temperature = 0.0;
    double m_feelsLike = 0.0;
    int m_humidity = 0;
    double m_windSpeed = 0.0;
    int m_windDirection = 0;
    int m_weatherCode = 0;
    QString m_description;
    QString m_iconName;
    bool m_isDay = true;

    // Status
    bool m_loading = false;
    bool m_hasError = false;
};