package com.weathergd.app

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView

class WeatherAdapter(private val weatherList: List<CityWeather>) :
    RecyclerView.Adapter<WeatherAdapter.WeatherViewHolder>() {

    class WeatherViewHolder(view: View) : RecyclerView.ViewHolder(view) {
        val cityName: TextView = view.findViewById(R.id.cityName)
        val temperature: TextView = view.findViewById(R.id.temperature)
        val feelsLike: TextView = view.findViewById(R.id.feelsLike)
        val windLevel: TextView = view.findViewById(R.id.windLevel)
        val uvLevel: TextView = view.findViewById(R.id.uvLevel)
        val humidity: TextView = view.findViewById(R.id.humidity)
        val pressure: TextView = view.findViewById(R.id.pressure)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): WeatherViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_weather, parent, false)
        return WeatherViewHolder(view)
    }

    override fun onBindViewHolder(holder: WeatherViewHolder, position: Int) {
        val weather = weatherList[position]
        holder.cityName.text = weather.cityName
        holder.temperature.text = "${weather.temperature}°C"
        holder.feelsLike.text = "体感: ${weather.feelsLike}°C"
        holder.windLevel.text = "风力: ${weather.windLevel}级"
        holder.uvLevel.text = "紫外线: ${weather.uvLevel}级"
        holder.humidity.text = "湿度: ${weather.humidity}%"
        holder.pressure.text = "气压: ${weather.pressure}hPa"
    }

    override fun getItemCount() = weatherList.size
}
