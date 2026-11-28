################################################################################
#
# rtl8812au-openipc
#
################################################################################

# Use the maintained morrownr 8812au driver as a separate test candidate.
# Pin the source commit so the kernel module build is reproducible.
RTL8812AU_OPENIPC_SITE = $(call github,morrownr,8812au-20210820,$(RTL8812AU_OPENIPC_VERSION))
RTL8812AU_OPENIPC_VERSION = 4722250273e4316daf9d8688e9916ea94c36a5ff

RTL8812AU_OPENIPC_LICENSE = GPL-2.0
RTL8812AU_OPENIPC_LICENSE_FILES = LICENSE

RTL8812AU_OPENIPC_MODULE_MAKE_OPTS = \
	CONFIG_RTL8812AU=m \
	KVER=$(LINUX_VERSION_PROBED) \
	KSRC=$(LINUX_DIR)

$(eval $(kernel-module))
$(eval $(generic-package))
