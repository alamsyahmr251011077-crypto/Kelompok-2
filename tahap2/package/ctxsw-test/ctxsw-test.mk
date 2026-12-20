CTXSW_TEST_VERSION = 1.0
CTXSW_TEST_SITE = $(BR2_EXTERNAL_IOTGW_PATH)/package/ctxsw-test/src
CTXSW_TEST_SITE_METHOD = local

define CTXSW_TEST_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(TARGET_LDFLAGS) \
		-o $(@D)/ctxsw-test $(@D)/ctxsw-test.c
endef

define CTXSW_TEST_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/ctxsw-test $(TARGET_DIR)/usr/bin/ctxsw-test
endef

$(eval $(generic-package))
