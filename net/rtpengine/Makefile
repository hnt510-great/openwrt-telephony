#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=rtpengine
include ./source.mk

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(BUILD_VARIANT)/$(PKG_NAME)-mr$(PKG_VERSION)

# When building in parallel, some files (like streambuf.c or dtmflib.c)
# are generated multiple times by the rtpengine build system.
# Intermittently they then contain garbage, leading to redefinition
# errors.
PKG_BUILD_PARALLEL:=0

NATIVE_TOOL_DEPENDS:=gperf perl
NATIVE_DEV_DEPENDS:=iptables-dev
NATIVE_DEV_DEPENDS+=$(addprefix PACKAGE_rtpengine||PACKAGE_rtpengine-no-transcode:,\
	glib2-dev json-glib-dev libevent2-dev libhiredis-dev libopenssl-dev libpcap-dev libpcre2-dev libwebsockets-openssl-dev libopus-dev xmlrpc-c-dev zlib-dev)
NATIVE_DEV_DEPENDS+=PACKAGE_rtpengine&&PACKAGE_libmosquitto-ssl||PACKAGE_rtpengine-no-transcode&&PACKAGE_libmosquitto-ssl:libmosquitto-ssl-dev
NATIVE_DEV_DEPENDS+=PACKAGE_rtpengine&&PACKAGE_libmosquitto-nossl||PACKAGE_rtpengine-no-transcode&&PACKAGE_libmosquitto-nossl:libmosquitto-nossl-dev
NATIVE_DEV_DEPENDS/transcode:=bcg729-dev libffmpeg-dev libmariadb-dev libspandsp3-dev
NATIVE_DEV_DEPENDS+=$(addprefix PACKAGE_rtpengine-recording:,\
	bcg729-dev glib2-dev libffmpeg-dev libmariadb-dev libopenssl-dev libcurl-dev)

PKG_CONFIG_DEPENDS+=CONFIG_PACKAGE_iptables-mod-rtpengine

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk

ENGINE_DEPENDS := \
	+glib2 \
	+json-glib \
	+libevent2 \
	+libevent2-pthreads \
	+libhiredis \
	+libip4tc \
	+libmosquitto \
	+libopenssl \
	+libpcap \
	+libpcre2 \
	+libwebsockets-openssl \
	+libopus \
	+xmlrpc-c \
	+xmlrpc-c-client \
	+zlib

ENGINE_DEPENDS_TRANSCODING := \
	$(ENGINE_DEPENDS) \
	+bcg729 \
	+libffmpeg-full \
	+libmariadb \
	+libspandsp3

RECORDING_DEPENDS := \
	+bcg729 \
	+glib2 \
	+libffmpeg-full \
	+libmariadb \
	+libopenssl \
	+libcurl

define Package/rtpengine/Template
$(call Package/rtpengine/Default)
  TITLE:=Sipwise RTP Engine
  CATEGORY:=Network
  SECTION:=net
  SUBMENU:=Telephony
  USERID:=$(RTPENGINE_USER)
endef

define Package/rtpengine/description/Template
The Sipwise NGCP rtpengine is a proxy for RTP traffic and other UDP
based media traffic. It's meant to be used with the Kamailio SIP proxy
and forms a drop-in replacement for any of the other available RTP and
media proxies.
endef

define Package/rtpengine
$(call Package/rtpengine/Template)
  VARIANT:=transcode
  DEPENDS := \
	  $(patsubst +%,+PACKAGE_rtpengine:%,$(ENGINE_DEPENDS_TRANSCODING)) \
	  +IPV6:libip6tc
endef

define Package/rtpengine/conffiles
/etc/config/rtpengine
/etc/init.d/rtpengine
/etc/rtpengine/rtpengine.conf
endef

define Package/rtpengine/description
$(call Package/rtpengine/description/Template)

Please consider installing kmod-ipt-rtpengine.

endef

define Package/rtpengine/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/daemon/rtpengine $(1)/usr/bin

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/rtpengine.init $(1)/etc/init.d/rtpengine

	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/rtpengine.conf $(1)/etc/config/rtpengine

	$(INSTALL_DIR) $(1)/etc/rtpengine
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/etc/rtpengine.conf \
				$(1)/etc/rtpengine/rtpengine.conf

	$(INSTALL_DIR) $(1)/etc/hotplug.d/iface
	$(INSTALL_BIN) ./files/rtpengine.hotplug \
		$(1)/etc/hotplug.d/iface/90-rtpengine
endef

define Package/rtpengine-no-transcode
$(call Package/rtpengine/Template)
  TITLE+= (no transcoding)
  VARIANT:=no-transcode
  CONFLICTS:=rtpengine
  DEPENDS := \
	  $(patsubst +%,+PACKAGE_rtpengine-no-transcode:%,$(ENGINE_DEPENDS)) \
	  +IPV6:libip6tc
endef

Package/rtpengine-no-transcode/conffiles=$(Package/rtpengine/conffiles)

define Package/rtpengine-no-transcode/description
$(call Package/rtpengine/description/Template)

This package comes without transcoding support.

Please consider installing kmod-ipt-rtpengine.

endef

Package/rtpengine-no-transcode/install=$(Package/rtpengine/install)

define Package/rtpengine-recording
$(call Package/rtpengine/Default)
  TITLE:=Sipwise RTP Recording Daemon
  CATEGORY:=Network
  SECTION:=net
  SUBMENU:=Telephony
  USERID:=$(RTPENGINE_USER)
  DEPENDS:=$(patsubst +%,+PACKAGE_rtpengine-recording:%,$(RECORDING_DEPENDS))
endef

define Package/rtpengine-recording/conffiles
/etc/config/rtpengine-recording
/etc/rtpengine/rtpengine-recording.conf
endef

define Package/rtpengine-recording/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) \
		$(PKG_BUILD_DIR)/recording-daemon/rtpengine-recording \
							$(1)/usr/bin

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/rtpengine-recording.init \
		$(1)/etc/init.d/rtpengine-recording

	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/rtpengine-recording.conf \
		$(1)/etc/config/rtpengine-recording

	$(INSTALL_DIR) $(1)/etc/rtpengine
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/etc/rtpengine-recording.conf \
				$(1)/etc/rtpengine/rtpengine-recording.conf
endef

define Package/iptables-mod-rtpengine
$(call Package/rtpengine/Default)
  TITLE:=Sipwise rtpengine iptables extension
  CATEGORY:=Network
  SECTION:=net
  SUBMENU:=Firewall
  DEPENDS:=+PACKAGE_iptables-mod-rtpengine:libxtables
ifeq ($(CONFIG_NATIVE_AMD64_KERNEL),y)
  USERID:=$(RTPENGINE_USER)
endif
endef

define Package/iptables-mod-rtpengine/install
	$(if $(CONFIG_NATIVE_AMD64_KERNEL),\
		$(INSTALL_DIR) $(1)/usr/lib/modprobe.d && \
		echo 'options xt_RTPENGINE proc_uid=$(RTPENGINE_USERID) proc_gid=$(RTPENGINE_GROUPID)' >$(1)/usr/lib/modprobe.d/xt_RTPENGINE.conf)
	$(INSTALL_DIR) $(1)/usr/lib/iptables
	$(INSTALL_BIN) \
		$(PKG_BUILD_DIR)/iptables-extension/libxt_RTPENGINE.so \
						$(1)/usr/lib/iptables
endef

NATIVE_MAKE_FLAGS+=RTPENGINE_VERSION=$(PKG_VERSION)
ifeq ($(BUILD_VARIANT),no-transcode)
  NATIVE_MAKE_FLAGS+=with_transcoding=no
endif

define Build/Configure
endef

define Build/Compile
ifneq ($(CONFIG_PACKAGE_iptables-mod-rtpengine),)
	$(call Build/Compile/Default,-C /work/src/iptables-extension)
endif

ifneq ($(CONFIG_PACKAGE_rtpengine)$(CONFIG_PACKAGE_rtpengine-no-transcode),)
	$(call Build/Compile/Default,-C /work/src/daemon)
endif

ifneq ($(CONFIG_PACKAGE_rtpengine-recording),)
	$(call Build/Compile/Default,-C /work/src/recording-daemon)
endif

endef

$(eval $(call BuildPackage,rtpengine-no-transcode))
$(eval $(call BuildPackage,iptables-mod-rtpengine))
$(eval $(call BuildPackage,rtpengine))
$(eval $(call BuildPackage,rtpengine-recording))
