#
# Copyright (C) 2014 - 2018 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=dahdi-headers
PKG_VERSION:=3.4.0
PKG_RELEASE:=3

PKG_SOURCE:=dahdi-linux-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/asterisk/dahdi-linux/releases/download/v$(PKG_VERSION)
PKG_HASH:=b1344d61b86f68ae3fb774b76657216c6bf3cca89e04bfc6c93dbefccc88c654

PKG_LICENSE:=GPL-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Vittorio Gambaletta <openwrt@vittgam.net>

PKG_UNPACK = $(HOST_TAR) -C "$(PKG_BUILD_DIR)" --strip-components=1 -xzf "$(DL_DIR)/$(PKG_SOURCE)"

include $(INCLUDE_DIR)/package.mk

define Package/dahdi-headers-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=DAHDI userspace interface headers
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/dahdi-headers-dev/install
	mkdir -p $(1)/usr/include/dahdi
	$(CP) $(PKG_BUILD_DIR)/include/dahdi/dahdi_config.h $(1)/usr/include/dahdi/
	$(CP) $(PKG_BUILD_DIR)/include/dahdi/fasthdlc.h     $(1)/usr/include/dahdi/
	$(CP) $(PKG_BUILD_DIR)/include/dahdi/kernel.h       $(1)/usr/include/dahdi/
	$(CP) $(PKG_BUILD_DIR)/include/dahdi/user.h         $(1)/usr/include/dahdi/
	$(CP) $(PKG_BUILD_DIR)/include/dahdi/wctdm_user.h   $(1)/usr/include/dahdi/
endef

define Package/dahdi-config
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Telephony
  TITLE:=Load the DAHDI core before userspace telephony services
  DEPENDS:=@NATIVE_AMD64_KERNEL +kmod-dahdi
  PKGARCH:=all
endef

define Package/dahdi-config/install
	$(INSTALL_DIR) $(1)/usr/lib/modules-load.d
	echo dahdi > $(1)/usr/lib/modules-load.d/dahdi.conf
endef

$(eval $(call BuildPackage,dahdi-headers-dev))
$(eval $(call BuildPackage,dahdi-config))
