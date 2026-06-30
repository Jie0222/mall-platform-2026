-- 修复 slider_image，不再使用带 _1.jpg 后缀的图片
USE crmeb_simple;

UPDATE eb_store_product SET slider_image = '["/products/air_fryer.jpg"]' WHERE id = 1;
UPDATE eb_store_product SET slider_image = '["/products/milk_powder.jpg"]' WHERE id = 2;
UPDATE eb_store_product SET slider_image = '["/products/camping_tent.jpg"]' WHERE id = 3;
UPDATE eb_store_product SET slider_image = '["/products/beauty_device.jpg"]' WHERE id = 4;
UPDATE eb_store_product SET slider_image = '["/products/headphone.jpg"]' WHERE id = 5;
UPDATE eb_store_product SET slider_image = '["/products/cookware_set.jpg"]' WHERE id = 6;
UPDATE eb_store_product SET slider_image = '["/products/kids_toy.jpg"]' WHERE id = 7;
UPDATE eb_store_product SET slider_image = '["/products/storage_set.jpg"]' WHERE id = 8;
UPDATE eb_store_product SET slider_image = '["/products/headphone_seckill.jpg"]' WHERE id = 9;
UPDATE eb_store_product SET slider_image = '["/products/beauty_bargain.jpg"]' WHERE id = 10;
UPDATE eb_store_product SET slider_image = '["/products/tent_combo.jpg"]' WHERE id = 11;

SELECT id, image, slider_image FROM eb_store_product WHERE is_del=0 ORDER BY id LIMIT 11;