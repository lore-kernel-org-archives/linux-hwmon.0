Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845670;
	b=eV39r4eBJ+wLmO/mCgp0tRhnTawaEotQXqo+FHZlbvN0lRbExMKjRkMsmqvhnXmFhJDT
	 w5FyYRwkUHu9ymD1Na9KhDoSxq/0JwyN7fdzZ5peytBGOzlrzgflgEl+uHZZ7F4XCA7UO
	 2kqgV+dQPedvAv5NhnoC6B6P9zP4WCP0tXewFN6JIO44pIx0XJcOHFH6KUOZQ13pKGE9K
	 Lr8PuAMGtnmn7oQIX5K6SzwGw4XBu7gwj8zFNIUzwH9YNrXg/NAXydhWaeJ1QRNndlne7
	 I/UXC31EMvVVP3T2ykqK4FopSRCumgz+C/oRP+FucdAPoNOIxBrXR6jcq6mupK5t1ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=jTzjTMK0zBk9D/kIDgAzS9fVQBKcniDx5PVBMtEHCJk=;
	b=XZI9lh8gADWU0YZtEFuN0/POQxgLtd58FuGNe21KhLRxmt9rzntwG7KJwdNnM1sFMWqZ
	 1UI5OhIfQt9/BS/0A+WcK4bKefCoRnyQ04OUeN4mZmpVZIFOeofhExQJ8++LBeUHj47iA
	 9cA/QflnNB26jEmpiSr6WeiABa/o6OFOzG4MW6Zvk/xotc5+f2QvRdtbS0LKny2UoZ6by
	 +lanMn7SH3oz6CieFiqQy0864hXOF3XwhMSXEYOX4NoYq2czYf2VRflyhuwnzfFoqnyo5
	 4ZahONUC5Rackegow8M/4NsSHM7WzmYFPw4A/cp9X7r8tSmIhgt0q8m8B3yLcglk1uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QHPT8Lj1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A944606A31A;
	Mon, 21 Dec 2026 09:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A944606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QHPT8Lj1
ARC-Seal: i=1; a=rsa-sha256; t=1797845383; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PLdPkfaoPP5zS1XCPjTqnxLSA0i1hQFeTI8H4Ltv1CTcaITmjn7scyY+6rBDZeZHxOwZnNPnKHsnA9ZhzWWzwwFp8h0lswWr8i1SvNy/QfF0CnkQuMbuuHnYfQ03gi0uAqRm0K4lRFJa8eDYd2+Pm26P9WKv87GxjYdndqXSbHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845383; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jTzjTMK0zBk9D/kIDgAzS9fVQBKcniDx5PVBMtEHCJk=; 
	b=g1OL6eAQtErdBqbynAeC1bqmYW/wHLBSDn421PRuQtBU/OgwNKVaj5RmtujBw9apAIezjeAcd7uhnnQpPtqcIq4/sG0fND4ayV0qi7+okOx8ePAgsryANxopmkybtSfuce1SVlIHXizwYExEO84eDkabZiV4AkpdRjJj0YIa9qM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=QHPT8Lj1TrIkQd866RxU2uHVWM+/853wWMu7r4dZaK7dWbNwFMQK4rhYASOLQABdF+5L0d4g7FDHBVhRGGY+x83TNt+PrNme7ru4rWdDUANOA+ZdeKG3ZBYPTmCX8soo309BFc5AtxbdKZ3xdI5kl8gbNsx0KEug7t0uEyWibxE=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=jTzjTMK0zBk9D/kIDgAzS9fVQBKcniDx5PVBMtEHCJk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845381726836.5974822778886;
	Mon, 21 Dec 2026 01:29:41 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>
Subject: [PATCH 3/9] hwmon: (it87) Add support for IT8696E
Date: Mon, 21 Dec 2026 01:28:23 -0800
Message-ID: <20261221092829.1053733-4-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Add support for the ITE IT8696E Super I/O chip, which is used on recent
Gigabyte boards. Its hardware monitoring registers are close to those of
the IT8689E, with a 12mV ADC, 16-bit fans, six fans, six PWM channels, six
temperature inputs, and AVCC3 on in9. It uses the extended PWM temperature
map, with seven temperature sources.

No datasheet is available. The chip parameters match those used by the
out-of-tree it87 driver [1].

The location of the temperature sensor type configuration is not known, so
do not report or allow changing the sensor types.

One step of the fan curve slope is 1 pwm per degree C on this chip, not
1/8 pwm as on some other chips. The driver only passes on the register
value, so just mention this in a comment.

The chip uses the generic pin configuration code path in it87_find(). AVCC3
is always reported on in9, so do not label in3 as AVCC as well.

On Gigabyte boards such as the Z890 AORUS ELITE WIFI7, the ACPI tables
claim the I/O ports of the chip, and the driver only loads with
ignore_resource_conflict=1.

[1] https://github.com/frankcrawford/it87

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst | 30 ++++++++++++++++++++----------
 drivers/hwmon/Kconfig        |  4 ++--
 drivers/hwmon/it87.c         | 28 +++++++++++++++++++++++++---
 3 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index defbcff4d5b8..8539dc66793a 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -57,6 +57,14 @@ Supported chips:
 
     Datasheet: Not publicly available
 
+  * IT8696E
+
+    Prefix: 'it8696'
+
+    Addresses scanned: from Super I/O config space (8 I/O ports)
+
+    Datasheet: Not publicly available
+
   * IT8705F
 
     Prefix: 'it87'
@@ -259,10 +267,11 @@ motherboard models.
 Description
 -----------
 
-This driver implements support for the IT8603E, IT8607E, IT8620E, IT8623E, IT8628E,
-IT8686E, IT8689E, IT8705F, IT8712F, IT8716F, IT8718F, IT8720F, IT8721F, IT8726F,
-IT8728F, IT8732F, IT8758E, IT8771E, IT8772E, IT8781F, IT8782F, IT8783E/F,
-IT8786E, IT8790E, IT8792E/IT8795E, IT87952E and SiS950 chips.
+This driver implements support for the IT8603E, IT8607E, IT8620E, IT8623E,
+IT8628E, IT8686E, IT8689E, IT8696E, IT8705F, IT8712F, IT8716F, IT8718F,
+IT8720F, IT8721F, IT8726F, IT8728F, IT8732F, IT8758E, IT8771E, IT8772E,
+IT8781F, IT8782F, IT8783E/F, IT8786E, IT8790E, IT8792E/IT8795E, IT87952E,
+and SiS950 chips.
 
 These chips are 'Super I/O chips', supporting floppy disks, infrared ports,
 joysticks and other miscellaneous stuff. For hardware monitoring, they
@@ -312,8 +321,9 @@ with ``ignore_resource_conflict=1``.
 The IT8620E and IT8628E are custom designs, hardware monitoring part is similar
 to IT8728F. It only supports 16-bit fan mode. Both chips support up to 6 fans.
 
-The IT8686E and IT8689E support newer autopwm, 12mV ADC, 16-bit fans, six fans, six PWM
-channels, PWM frequency 2, six temperature inputs, and AVCC3 (in9).
+The IT8686E, IT8689E, and IT8696E support newer autopwm, 12mV ADC, 16-bit fans,
+six fans, six PWM channels, PWM frequency 2, six temperature inputs, and AVCC3
+(in9). The temperature sensor types are not reported for the IT8696E.
 
 The IT8790E, IT8792E/IT8795E and IT87952E support up to 3 fans. 16-bit fan
 mode is always enabled.
@@ -342,14 +352,14 @@ of 0.016 volt.  IT8603E, IT8721F/IT8758E and IT8728F can measure between 0 and
 2.8 volts with a resolution of 0.0109 volt.  The battery voltage in8 does not
 have limit registers.
 
-On the IT8603E, IT8620E, IT8628E, IT8686E, IT8689E, IT8721F/IT8758E, IT8732F, IT8781F,
-IT8782F, and IT8783E/F, some voltage inputs are internal and scaled inside the
-chip:
+On the IT8603E, IT8620E, IT8628E, IT8686E, IT8689E, IT8696E, IT8721F/IT8758E,
+IT8732F, IT8781F, IT8782F, and IT8783E/F, some voltage inputs are internal and
+scaled inside the chip:
 
 * in3 (optional)
 * in7 (optional for IT8781F, IT8782F, and IT8783E/F)
 * in8 (always)
-* in9 (IT8603E, IT8622E, and IT8689E: always AVCC3;
+* in9 (IT8603E, IT8622E, IT8689E, and IT8696E: always AVCC3;
   IT8686E: AVCC3 if enabled; others: optional)
 
 The driver handles this transparently so user-space doesn't have to care.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 2513ad19b0f5..bd2c80bdeb0e 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -963,8 +963,8 @@ config SENSORS_IT87
 	  If you say yes here you get support for ITE IT8705F, IT8712F, IT8716F,
 	  IT8718F, IT8720F, IT8721F, IT8726F, IT8728F, IT8732F, IT8758E,
 	  IT8771E, IT8772E, IT8781F, IT8782F, IT8783E/F, IT8786E, IT8790E,
-	  IT8603E, IT8607E, IT8620E, IT8623E, IT8628E, IT8686E, and IT8689E
-	  sensor chips, and the SiS950 clone.
+	  IT8603E, IT8607E, IT8620E, IT8623E, IT8628E, IT8686E, IT8689E,
+	  and IT8696E sensor chips, and the SiS950 clone.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called it87.
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index c205353b8bd1..3590a85fb397 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -19,6 +19,7 @@
  *            IT8628E  Super I/O chip w/LPC interface
  *            IT8686E  Super I/O chip w/LPC interface
  *            IT8689E  Super I/O chip w/LPC interface
+ *            IT8696E  Super I/O chip w/LPC interface
  *            IT8705F  Super I/O chip w/LPC interface
  *            IT8712F  Super I/O chip w/LPC interface
  *            IT8716F  Super I/O chip w/LPC interface
@@ -68,7 +69,8 @@
 
 enum chips { it87, it8712, it8716, it8718, it8720, it8721, it8728, it8732,
 	     it8771, it8772, it8781, it8782, it8783, it8786, it8790,
-	     it8792, it8603, it8607, it8613, it8620, it8622, it8628, it8686, it8689, it87952 };
+	     it8792, it8603, it8607, it8613, it8620, it8622, it8628, it8686,
+	     it8689, it8696, it87952 };
 
 static struct platform_device *it87_pdev[2];
 
@@ -170,6 +172,7 @@ static inline void superio_exit(int ioreg, bool noexit)
 #define IT8628E_DEVID 0x8628
 #define IT8686E_DEVID 0x8686
 #define IT8689E_DEVID 0x8689
+#define IT8696E_DEVID 0x8696
 #define IT87952E_DEVID 0x8695
 
 /* Logical device 4 (Environmental Monitor) registers */
@@ -600,6 +603,17 @@ static const struct it87_devices it87_devices[] = {
 		.num_temp_map = 3,
 		.smbus_bitmap = BIT(1) | BIT(2),
 	},
+	[it8696] = {
+		.name = "it8696",
+		.model = "IT8696E",
+		.features = FEAT_NEWER_AUTOPWM | FEAT_12MV_ADC | FEAT_16BIT_FANS
+		  | FEAT_TEMP_OFFSET | FEAT_SIX_FANS | FEAT_IN7_INTERNAL
+		  | FEAT_SIX_PWM | FEAT_PWM_FREQ2 | FEAT_SIX_TEMP | FEAT_AVCC3
+		  | FEAT_NEW_TEMPMAP,
+		.reg_pwm = IT87_REG_PWM,
+		.num_temp_map = 7,
+		.smbus_bitmap = BIT(1) | BIT(2),
+	},
 	[it87952] = {
 		.name = "it87952",
 		.model = "IT87952E",
@@ -1036,7 +1050,8 @@ static void it87_update_pwm_ctrl(struct it87_data *data, int nr)
 						IT87_REG_AUTO_TEMP(nr, i));
 		/*
 		 * 0: start pwm value (base + 3)
-		 * 1: pwm slope (base + 4, 1/8th pwm)
+		 * 1: pwm slope (base + 4), 1 pwm per degree C on IT8696E,
+		 *    1/8 pwm per degree C on some other chips
 		 *
 		 * The start pwm value and the manual duty cycle share a
 		 * register. In manual mode, keep the last known start value.
@@ -1402,6 +1417,9 @@ static int get_temp_type(struct it87_data *data, int index)
 		if (!(reg & 0xc0) && index == 3)
 			type = ttype;
 		break;
+	case it8696:
+		/* Sensor type configuration is unknown, do not report it */
+		return 0;
 	default:
 		break;
 	}
@@ -3027,6 +3045,9 @@ static int __init it87_find(int sioaddr, unsigned short *address,
 	case IT8689E_DEVID:
 		sio_data->type = it8689;
 		break;
+	case IT8696E_DEVID:
+		sio_data->type = it8696;
+		break;
 	case IT87952E_DEVID:
 		sio_data->type = it87952;
 		break;
@@ -3481,7 +3502,8 @@ static int __init it87_find(int sioaddr, unsigned short *address,
 			sio_data->need_in7_reroute = true;
 			pr_notice("Routing internal VCCH5V to in7\n");
 		}
-		if (reg & BIT(0))
+		/* in3 is not AVCC if AVCC3 is always reported on in9 */
+		if ((reg & BIT(0)) && !has_avcc3(config))
 			sio_data->internal |= BIT(0);
 		if (reg & BIT(1))
 			sio_data->internal |= BIT(1);
-- 
2.56.1

