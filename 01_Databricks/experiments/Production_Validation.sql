-- Databricks notebook source
SELECT
    (SELECT COUNT(*)
     FROM retail_dev.dbt_prod.mart_customer_intelligence)
        AS customers,

    (SELECT COUNT(*)
     FROM retail_dev.dbt_prod.mart_product_performance)
        AS products,

    (SELECT COUNT(*)
     FROM retail_dev.dbt_prod.int_order_baskets)
        AS order_baskets,

    (SELECT COUNT(*)
     FROM retail_dev.dbt_prod.fct_order_baskets_incremental)
        AS incremental_orders;