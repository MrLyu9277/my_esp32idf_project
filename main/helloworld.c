#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_log.h"
// #include "xl9555.h"
#define TAG "main"

void taskA(void *param)
{
    while (1)
    {
        ESP_LOGI("taskA:", "**********************************");
        vTaskDelay(pdMS_TO_TICKS(500));
    }
}
void taskB(void *param)
{
    while (1)
    {
        ESP_LOGI("taskB:", "----------------------------------");
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}
void app_main(void)
{
    TaskHandle_t taskA_handle = NULL, taskB_handle = NULL;
    xTaskCreatePinnedToCore(taskA, "taskA", CONFIG_MAIN_TASK_STACK_SIZE, NULL, 3, &taskA_handle, 1);
    xTaskCreatePinnedToCore(taskB, "taskB", CONFIG_MAIN_TASK_STACK_SIZE, NULL, 3, &taskB_handle, 1);
}
