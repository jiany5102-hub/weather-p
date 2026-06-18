package com.weathergd.app

data class CityWeather(
    val cityName: String,           // 城市名称
    val temperature: Int,           // 当前温度 (°C)
    val feelsLike: Int,            // 体感温度 (°C)
    val windLevel: Int,            // 风力强度 (1-3级)
    val uvLevel: Int,              // 紫外线强度 (1-3级)
    val humidity: Int,             // 湿度百分比 (%)
    val pressure: Int              // 气压 (hPa)
)
