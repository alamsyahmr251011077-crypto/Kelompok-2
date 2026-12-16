SENSOR_SIM_VERSION = 1.0
SENSOR_SIM_SITE = $(BR2_EXTERNAL_IOTGW_PATH)/package/sensor-sim/src
SENSOR_SIM_SITE_METHOD = local

define SENSOR_SIM_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/sensor_sim.py $(TARGET_DIR)/usr/bin/sensor_sim.py
endef

define SENSOR_SIM_INSTALL_INIT_SYSTEMD
	$(INSTALL) -D -m 0644 $(@D)/sensor-sim.service \
		$(TARGET_DIR)/usr/lib/systemd/system/sensor-sim.service
	mkdir -p $(TARGET_DIR)/etc/systemd/system/multi-user.target.wants
	ln -sf /usr/lib/systemd/system/sensor-sim.service \
		$(TARGET_DIR)/etc/systemd/system/multi-user.target.wants/sensor-sim.service
endef

$(eval $(generic-package))
