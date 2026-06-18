package com.weathergd.app

import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.widget.ImageView
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

class MainActivity : AppCompatActivity() {

    private lateinit var backgroundImage: ImageView
    private lateinit var recyclerView: RecyclerView
    private lateinit var weatherAdapter: WeatherAdapter
    private val handler = Handler(Looper.getMainLooper())
    private var currentBackgroundIndex = 0
    private val backgrounds = listOf(R.drawable.background1, R.drawable.background2)

    private val backgroundSwitcher = object : Runnable {
        override fun run() {
            currentBackgroundIndex = (currentBackgroundIndex + 1) % backgrounds.size
            backgroundImage.setImageResource(backgrounds[currentBackgroundIndex])
            handler.postDelayed(this, 2000) // 每2秒切换
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        backgroundImage = findViewById(R.id.backgroundImage)
        recyclerView = findViewById(R.id.weatherRecyclerView)

        // 设置RecyclerView
        recyclerView.layoutManager = LinearLayoutManager(this)
        weatherAdapter = WeatherAdapter(getGuangdongCitiesWeather())
        recyclerView.adapter = weatherAdapter

        // 开始背景图片轮播
        handler.post(backgroundSwitcher)
    }

    override fun onDestroy() {
        super.onDestroy()
        handler.removeCallbacks(backgroundSwitcher)
    }

    private fun getGuangdongCitiesWeather(): List<CityWeather> {
        // 广东省主要城市天气数据（模拟数据）
        return listOf(
            CityWeather("广州", 32, 34, 2, 2, 65, 1013),
            CityWeather("深圳", 31, 33, 2, 3, 70, 1012),
            CityWeather("珠海", 30, 32, 1, 2, 68, 1014),
            CityWeather("汕头", 33, 35, 3, 3, 72, 1011),
            CityWeather("佛山", 32, 34, 2, 2, 66, 1013),
            CityWeather("韶关", 29, 31, 1, 1, 60, 1015),
            CityWeather("湛江", 31, 33, 2, 2, 75, 1012),
            CityWeather("肇庆", 30, 32, 1, 2, 64, 1014),
            CityWeather("江门", 31, 33, 2, 2, 67, 1013),
            CityWeather("茂名", 32, 34, 2, 3, 70, 1012),
            CityWeather("惠州", 31, 33, 2, 2, 68, 1013),
            CityWeather("梅州", 28, 30, 1, 1, 62, 1015),
            CityWeather("汕尾", 32, 34, 2, 3, 73, 1011),
            CityWeather("河源", 29, 31, 1, 2, 61, 1014),
            CityWeather("阳江", 31, 33, 2, 2, 74, 1012),
            CityWeather("清远", 30, 32, 1, 1, 63, 1014),
            CityWeather("东莞", 32, 34, 2, 2, 69, 1013),
            CityWeather("中山", 31, 33, 2, 2, 68, 1013),
            CityWeather("潮州", 33, 35, 3, 3, 71, 1011),
            CityWeather("揭阳", 32, 34, 2, 3, 72, 1011),
            CityWeather("云浮", 30, 32, 1, 2, 65, 1014)
        )
    }
}
