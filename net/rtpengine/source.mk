PKG_VERSION:=11.5.1.49
PKG_RELEASE:=2

PKG_SOURCE:=rtpengine-mr$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/sipwise/rtpengine/tar.gz/mr$(PKG_VERSION)?
PKG_HASH:=33e9565ad221ba86bb985d3983a3871edc17c0b4221bc220fdb3715fce0a828a

PKG_LICENSE:=GPL-3.0
PKG_LICENSE_FILES:=LICENSE

RTPENGINE_USERID:=378
RTPENGINE_GROUPID:=$(RTPENGINE_USERID)
RTPENGINE_USER:=rtpengine=$(RTPENGINE_USERID):rtpengine=$(RTPENGINE_GROUPID)

define Package/rtpengine/Default
  URL:=https://github.com/sipwise/rtpengine
endef
