Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798870279;
	b=t/jRpPu/bj0haeHY3JT5PVlP+hPrPThatrVB8KYQi9nyVRChzh3jqW+0f46ydBzWyOny
	 GlrRN2RWzzsK/GiBsYgVASgKLL+B4ccD7TQafL5NxXZei8syOgKUAyyYI4FBu6udPyAHp
	 YiVFnm4pkk3/c3VpzowZ4nwLUqOMX9JHtmUzC0nfRr1cqUWQeqbc0AEc9frZzqHvfbs8o
	 St4feFEAnK1+0sgTwBDMznW0Di0QJHHpbEkWHGBReT3v4ZJABKRf+4OzSFNYZSiYhl3HI
	 Bj3DtGMZecN3NYmxYosH5QCgs3/5019m472Qyi6i2prKLbmrk3sAKoUKsJXUpbiPrYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870279;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nn+5RU7UOcITU2qzxA0qkaqeark4l5y1uJ5D14owf24=;
	b=eCbLB3qdba0lGabY++6mDn4cWcPqfi2T942QTo3tdatBgT9YmIiGulYS1dfkbDwP5S5A
	 Xkta9bgUoW5wyj38uatoe1W/Z/Ey7iUMU5uO50YQeM/EGx60tap+9+ZG0WMh70tldarGt
	 7bZ7cTLGsUTvms0L6HlENA5y+9M3NJw05sste6r+8rq9AWwW+9IdY6q9b1/uXsxQ6qSBE
	 9L9KKZehKCLIL7NzZNnHHXBbnngb2hcLcTdh5ZXvDNglwacoVNqPZRuAN2FAxIjs18tcr
	 w7Z/5zekZU3lXeJGaVMQPATFgm8SOlXQLUlaL4ZFZVIIfPKNw+sPtVDGNIVhtvRzVxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTcOpDP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DED606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 06:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTcOpDP+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798870278;
	b=RAT21rACsZgnjYyY4uode1b68VOu8/wWwdbSeYnXuhIm3o0TsOm0wA4lNMZ1GgSgiLZX
	 U7Mvdxjlu+hrzyqr1USLWS+i9Zwr3onOWg0tE7GB7iWLCl6oba2WQKUpW47vhHWmq0q0O
	 UAO2VRVWZ2ReWU6/RvLKbKfNeki/1bRcasi/rgAAbuZbesnFV/Nn8sZ8n5Xhk2SPmGP4o
	 LAVQrjgn0VWStYSeT0UH8jCfEqczA4DXN7Y3Hm8SdtGExCJwey30dYOyo8Xkrm+BkaFkU
	 d0JaBjmifFBMgnDzyNvjegfdBNeE6SdNLogbkpR0lqCFEy0iD6ChGm4iT2TlJ1CD+4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798870278;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nn+5RU7UOcITU2qzxA0qkaqeark4l5y1uJ5D14owf24=;
	b=KO4LceE7tl0P5OZ315WnNMqGRHzvzHUseLDYGkDnxmELIQNfzMAo5aZManpGWFGGg5B+
	 3uUwaZwWAvJ+FCI9hCYNkvSNLkGFeilQ0tYmK6JzXF/LRE5qnfnzoAZ6GnUeIZ+bJOx/b
	 OG0oYIMjqnyrsbAsEEV5fi5pjJud+EvfWN/1JCQENKn4ceaYJPim2pmAizXKztHOczqNb
	 O3R7kv40n9etz+9jxIQSwaIRAlv058hzmqwXFKQyxyybHCeeuU0NJRc7y0rq5871/OMJ0
	 o+7qTAoSRO/B8EhFGO5N5LubwQjzFaZ1C/pMgjpuEpbRwHJpEqjNds3mb4hkjAoz2SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4832B1F000CA;
	Sat,  2 Jan 2027 06:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798870278;
	bh=nn+5RU7UOcITU2qzxA0qkaqeark4l5y1uJ5D14owf24=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hTcOpDP+qtBUQQ6MHNXjkY7A8OyMxn8k89RCfbeT1hXbWd3yEoDOwpzetyCFNXeZv
	 iUNQ0WQvcjKUMr/R71RGOsa6rHEqVji0+EvoTzxU+4CvazgPW1I/fFAtThDam3rWcl
	 VZDIcIq1tiIwzXbMNiTbXXKxDrHfuqHWAbAC9Jy/wvk/kBXJ9plEpXaxr7/cTMFwSr
	 ZHuoj+BRj1t46zoG1WJUC2exPfr6xJOR2L5q9Cz/5/GWa811J58eLcQDMsmSw1vX3Z
	 iSIwFgw+kafWTMvIppoZqgaltfLArLPJPr2CWYyCfxQNS9hHlVRxa+yrcwNQ2h3m4t
	 Z3ZVVLq5WIB+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9640459499;
	Sat,  2 Jan 2027 06:11:17 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 01:10:43 -0500
Subject: [PATCH] hwmon: (sch56xx) use guard(mutex) and scoped_guard() for
 locking
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-hwmon-sch56xx-guard-v1-1-384bf51f412c@mailum.com>
X-B4-Tracking: v=1; b=H4sIAOKUOGsC/x3MPQqAMAxA4atIZgNpxd+riEOp0WawSotaEO9uc
 fyG9x6IHIQjDMUDgS+JsvsMVRZgnfEro8zZoEm3pEiju7fdY7SublLC9TRhRmM7TbVVxFUPuTw
 CL5L+6zi97wesKanhZQAAAA==
X-Change-ID: 20270102-hwmon-sch56xx-guard-ac8205c10e39
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798870276; l=4323;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=7s5u4y6Yf5Glar9wF70dMveeRMMI3rCleKe1QK7OqWE=;
 b=uG4vuFB9eady8f9NNG2pMPsd/hU29kUMnVCliDexcQ6U7PbLJhbfUyrjP8KlhJh7KquGHll3g
 JuzpK+7PQzQCiE0VNwLj3fcS1ryrS4pTh/0O5LkjKgnPk5pZrP/ga2d
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Let guard(mutex) and scoped_guard() handle unlocking the bus and
watchdog mutexes automatically instead of spelling out mutex_unlock()
on every exit path.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/hwmon/sch56xx-common.c | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/hwmon/sch56xx-common.c b/drivers/hwmon/sch56xx-common.c
index 3ca9e6c6149ae9c0c17f5164b99c527fb45032b2..1206c152d24f04c2c150422fa554a17be5f5ed30 100644
--- a/drivers/hwmon/sch56xx-common.c
+++ b/drivers/hwmon/sch56xx-common.c
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/platform_device.h>
@@ -285,9 +286,8 @@ static int sch56xx_reg_write(void *context, unsigned int reg, unsigned int val)
 	struct sch56xx_bus_context *bus = context;
 	int ret;
 
-	mutex_lock(bus->lock);
+	guard(mutex)(bus->lock);
 	ret = sch56xx_write_virtual_reg(bus->addr, (u16)reg, (u8)val);
-	mutex_unlock(bus->lock);
 
 	return ret;
 }
@@ -297,9 +297,8 @@ static int sch56xx_reg_read(void *context, unsigned int reg, unsigned int *val)
 	struct sch56xx_bus_context *bus = context;
 	int ret;
 
-	mutex_lock(bus->lock);
+	guard(mutex)(bus->lock);
 	ret = sch56xx_read_virtual_reg(bus->addr, (u16)reg);
-	mutex_unlock(bus->lock);
 
 	if (ret < 0)
 		return ret;
@@ -373,11 +372,10 @@ static int watchdog_set_timeout(struct watchdog_device *wddev,
 		control = data->watchdog_control & ~SCH56XX_WDOG_TIME_BASE_SEC;
 
 	if (data->watchdog_control != control) {
-		mutex_lock(data->io_lock);
+		guard(mutex)(data->io_lock);
 		ret = sch56xx_write_virtual_reg(data->addr,
 						SCH56XX_REG_WDOG_CONTROL,
 						control);
-		mutex_unlock(data->io_lock);
 		if (ret)
 			return ret;
 
@@ -419,20 +417,20 @@ static int watchdog_start(struct watchdog_device *wddev)
 	 * first!
 	 */
 
-	mutex_lock(data->io_lock);
+	guard(mutex)(data->io_lock);
 
 	/* 1. Reset the watchdog countdown counter */
 	ret = sch56xx_write_virtual_reg(data->addr, SCH56XX_REG_WDOG_PRESET,
 					data->watchdog_preset);
 	if (ret)
-		goto leave;
+		return ret;
 
 	/* 2. Enable output */
 	val = data->watchdog_output_enable | SCH56XX_WDOG_OUTPUT_ENABLE;
 	ret = sch56xx_write_virtual_reg(data->addr,
 					SCH56XX_REG_WDOG_OUTPUT_ENABLE, val);
 	if (ret)
-		goto leave;
+		return ret;
 
 	data->watchdog_output_enable = val;
 
@@ -441,9 +439,7 @@ static int watchdog_start(struct watchdog_device *wddev)
 	if (val & 0x01)
 		outb(0x01, data->addr + 9);
 
-leave:
-	mutex_unlock(data->io_lock);
-	return ret;
+	return 0;
 }
 
 static int watchdog_trigger(struct watchdog_device *wddev)
@@ -452,10 +448,9 @@ static int watchdog_trigger(struct watchdog_device *wddev)
 	int ret;
 
 	/* Reset the watchdog countdown counter */
-	mutex_lock(data->io_lock);
+	guard(mutex)(data->io_lock);
 	ret = sch56xx_write_virtual_reg(data->addr, SCH56XX_REG_WDOG_PRESET,
 					data->watchdog_preset);
-	mutex_unlock(data->io_lock);
 
 	return ret;
 }
@@ -467,10 +462,9 @@ static int watchdog_stop(struct watchdog_device *wddev)
 	u8 val;
 
 	val = data->watchdog_output_enable & ~SCH56XX_WDOG_OUTPUT_ENABLE;
-	mutex_lock(data->io_lock);
+	guard(mutex)(data->io_lock);
 	ret = sch56xx_write_virtual_reg(data->addr,
 					SCH56XX_REG_WDOG_OUTPUT_ENABLE, val);
-	mutex_unlock(data->io_lock);
 	if (ret)
 		return ret;
 
@@ -493,12 +487,10 @@ void sch56xx_watchdog_register(struct device *parent, u16 addr, u32 revision,
 	int err, control, output_enable;
 
 	/* Cache the watchdog registers */
-	mutex_lock(io_lock);
-	control =
-		sch56xx_read_virtual_reg(addr, SCH56XX_REG_WDOG_CONTROL);
-	output_enable =
-		sch56xx_read_virtual_reg(addr, SCH56XX_REG_WDOG_OUTPUT_ENABLE);
-	mutex_unlock(io_lock);
+	scoped_guard(mutex, io_lock) {
+		control = sch56xx_read_virtual_reg(addr, SCH56XX_REG_WDOG_CONTROL);
+		output_enable = sch56xx_read_virtual_reg(addr, SCH56XX_REG_WDOG_OUTPUT_ENABLE);
+	}
 
 	if (control < 0)
 		return;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-hwmon-sch56xx-guard-ac8205c10e39

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


