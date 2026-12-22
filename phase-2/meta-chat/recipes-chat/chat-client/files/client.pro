QT       += core gui widgets network
greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET   = chat-client
TEMPLATE = app

SOURCES += main.cpp client.cpp
HEADERS += client.h

CONFIG += c++11
