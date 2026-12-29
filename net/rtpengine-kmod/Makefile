#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=rtpengine-kmod
include ../rtpengine/source.mk

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)/rtpengine-mr$(PKG_VERSION)
PKG_EXTMOD_SUBDIRS:=kernel-module

include $(INCLUDE_DIR)/package.mk

define KernelPackage/ipt-rtpengine
$(call Package/rtpengine/Default)
  TITLE:=Sipwise rtpengine netfilter module
  SUBMENU:=Netfilter Extensions
  FILES:=$(PKG_BUILD_DIR)/kernel-module/xt_RTPENGINE.$(LINUX_KMOD_SUFFIX)
  AUTOLOAD:=$(call AutoProbe,xt_RTPENGINE)
  DEPENDS := \
	  +PACKAGE_kmod-ipt-rtpengine:kmod-crypto-aead \
	  +PACKAGE_kmod-ipt-rtpengine:kmod-crypto-hash \
	  +PACKAGE_kmod-ipt-rtpengine:kmod-ipt-core
  MODPARAMS.xt_RTPENGINE := \
	  proc_uid=$(RTPENGINE_USERID) \
	  proc_gid=$(RTPENGINE_GROUPID)
  USERID:=$(RTPENGINE_USER)
endef

define KernelPackage/ipt-rtpengine/conffiles
/etc/modules.d/ipt-rtpengine
endef

define KernelPackage/ipt-rtpengine/description
Netfilter kernel module for rtpengine

endef

define Build/Configure
endef

define Build/Compile
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/kernel-module" RTPENGINE_VERSION=$(PKG_VERSION) modules
endef

$(eval $(call KernelPackage,ipt-rtpengine))
