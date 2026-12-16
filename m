Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409283;
	b=CAeDsXT+4QG1UUmf02lwy6OwJDt7Jh7EU6geqjh+UyU+iyv3kF5ZhQYsW44ODidRwpeT
	 0fludU7pOLx93A44peg3TtMRx/AEIOMAA40deIWJCYmEoCRmG/f0v+xkjCRq4G/v6G6w6
	 /JyOQmjM1ABQlzjMUmINpFWFr/bZao3gBK0nbagNegVcbkMPIEJgiS4/1L22XtNgmBqiP
	 VYYw9qEY+7a5RDZ6UygNalCcilXv4meDnrafGkQSCNN6s2bh9UchGNzqIGm/WrvlcSLKU
	 jzxJvbBPTJtDbAmyqAz4JtNi2NR8cI66r0gLMBjl9RH//7K4KYj7TKtWwvoYhB35vbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0/yTC62ZgvbuxUOR28eo4yQXyyNIr8f2orMXCdTJ+MU=;
	b=Pl1lMbcWkhes4p2/5SZw9Cqrd88kcKg3vh03gw5mo8xVRsUATPfvEoQT50hv8giSe73w
	 u7RbSaLXHdnrKoPN0FO+4brBb9IgQVnkIWvBfIHL33q95HIQmFozmM8J8NM6OBcYbT9fT
	 XOge2zdseM0L4mQRPMh8CdCyjVVLXYs5OkselcmTM3ZEzbKfOCNIci/DKD4u6RoTEkywU
	 v9X4jfPPH1aA1O+JhXFfwhZXXdn2rOplsYvkp7kfMFL4RaQC5xwiH4+R0EThB8SoEYuez
	 /XDwumteuJEYic0V5YcV63CpjCtfDWtoaw1UF6VIYpkpR/MJ0nwFhSsaz7i3yRybSTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=OcxiytNK;
	arc=none smtp.remote-ip=148.163.152.46
Received: from mx0b-00823401.pphosted.com (mx0b-00823401.pphosted.com [148.163.152.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260B6606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=OcxiytNK
Received: from pps.filterd (m0355090.ppops.net [127.0.0.1])
	by m0355090.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AW1c2616199;
	Wed, 16 Dec 2026 08:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=DKIM202306; bh=0/yTC62Zgv
	buxUOR28eo4yQXyyNIr8f2orMXCdTJ+MU=; b=OcxiytNK6P9i6v3CttMmpSQUD/
	455QMvKjfOwSWr13AD9sb8PlBzs7Msl70wQKEc7jidKx2ci+A2+1m0xb9LFdYq0K
	sskrKkFWZlFmSCi8dOvW0BBBFquN74mo2slsVV5TYjYkADP6cAfnjVNHQdAH6V6+
	HkHYykJHOS6VQ308c2zEJH2SY5cVUx4/hSKbWdH71e97gWZt1S3IIWOW15OAchHV
	Fd8BlEWis3MryDQBJ2MFBtFzMuJmXcVa109LH8FPKCYOyOS/scQ4uj9XEYYeTCnF
	DsmDSoGaQf7lc7m67YVfDgRD8so4nlXuwYIo7y3zDVAf3lho22xjIZqgklyQ==
Received: from hkglppfpool2.lenovo.com ([103.30.235.219])
	by m0355090.ppops.net (PPS) with ESMTPS id 4jhhkpwy39-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:21:03 +0000 (GMT)
Received: from hetlppfpool2.lenovo.com (unknown [10.196.132.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool2.lenovo.com (Postfix) with ESMTPS id 4jq6FH6JFkz1yfbXC;
	Wed, 16 Dec 2026 08:16:19 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hetlppfpool2.lenovo.com (Postfix) with ESMTPS id 4jq6Lh2Fchz18W8ny;
	Wed, 16 Dec 2026 08:21:00 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v2 1/2] hwmon: (lenovo-shm-sensors) Add support for the NCT6692D
Date: Wed, 16 Dec 2026 16:20:58 +0800
Message-ID: <20261216082059.61796-2-lijq9@lenovo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216082059.61796-1-lijq9@lenovo.com>
References: <20261216082059.61796-1-lijq9@lenovo.com>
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
X-Authority-Analysis: v=2.4 cv=QqjLTlyd c=1 sm=1 tr=0 ts=6b2249ef cx=c_pps
 a=Z3w50ro9cqVPZ6U0/1IFzw==:117 a=Z3w50ro9cqVPZ6U0/1IFzw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=ZyEuT479hi48zPIlagN0:22 a=8k6WQxmsAAAA:8 a=9XHk10vt5RDP0EaBl3wA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfX3UDqvN/vhlfv
 GbJUulAZ9QPkAghlzqfQM3oghbXQqtbL09vEt5HGYcrx9c7z3gwQEww8pVNYPXVrajdrujP5QSF
 fKqzz/Bl9sjoZiSDzoON+I6DpqBbCXSgauehdsnA+3lY7harPPyMVH4JnRvkHudp8uLOlNHqloL
 qNh9prYcR23eWoZCZLoFHc3T9nzblx4tAL5QlhayVyos2Z33HT1l9AqkNxRdVhMXxaYhUFcLesK
 gQzxbSlFEQDhSdWkorpxleS8acATdF9Qlmrcq9ENu1ucEC1Sv9GxOVbbFbPvlEGvYepp2e7FGrZ
 39GFGbnA4TtRIQ51CUlFqmxvQl4ThFcO0VBP4D8PoXBcS1vj0/NRfX1YEvCKa2Bs5CUeSo9kimY
 TNLQbgbTmmEeI9Ru1+9u0S/6R8jcq1sxZW6vkIJaG1ygY3KHWeYJMmewZeMyBqOkPLs2pTGpPdY
 TfPzcumV7wwRciVkHDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfXyEbOZsnjQ96r
 DvQGTkjeHTYpmo1D7D4m/9mYsAgyC4TWI5jiXGAuH2YKRwFPCkAjbyn5i3zqtF5iYJo4i+m1D34
 W7TkgUwrAE3x+nuzcOiYmXzlOZMRAzU=
X-Proofpoint-GUID: JgEbXxnT_jbgC712AXXcfS__lAMaAb_D
X-Proofpoint-ORIG-GUID: JgEbXxnT_jbgC712AXXcfS__lAMaAb_D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=-20 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160033

The NCT6692D is the embedded controller on the ThinkStation P3 Tower
(13th generation Core, board 1064). It uses the same shared-memory
window mechanism as the NCT6801D and lays the sensor data out at the
same offsets: temperatures from 0x24 to 0x32, and ten fan tachometers
starting at 0x50, two bytes each, big endian. It still gets a layout of
its own, because only part of the channel mapping is documented for this
board.

On that machine the sensors are in the window at 0xfe0b0200; the other
enabled windows hold no plausible data and are skipped by the content
check. Under load the channel at 0x30 follows the CPU, going from 38 to
89 C while the ACPI TCPU zone goes from 38 to 92 C, and the channel at
0x32 stays flat at 35 C. Two fan channels ramp from 788 to 2508 RPM in
the same interval.

The firmware describes part of the window:

	OperationRegion (DTGT, SystemMemory, 0xFE0B0220, 0x40)
	Field (DTGT, AnyAcc, NoLock, Preserve)
	{
		Offset (0x06), SYST, 16,
		Offset (0x10), CPUT, 8,
		Offset (0x12), PCHT, 8,
	}

DTGT starts at the window plus 0x20, so those fields are the channels at
0x26, 0x30 and 0x32, and they are named after them. The remaining
temperatures and the fan channels are not described anywhere, so those
are exposed by number. Board 106f, the Core Ultra based second
generation of this machine, keeps the plain LENOVO_SHM_P3TWR entry; the
new one is LENOVO_SHM_P3TWR_G1 to tell the two apart.

The DSDT also provides WMI1.WQD1..WQD5, which read the same bytes under
the MWMI mutex, gated by FAAS bit 3. That bit is clear on the tested
machine, so the driver binds and both access paths stay apart.

While at it, drop the comments that described the NCT6801D as the only
controller and the 106f layout as the only one known to be correct.

Signed-off-by: Jiqi Li <lijq9@lenovo.com>
---
Changes in v2:
- Update the file header comment to name the controllers as examples
- Drop the comment that called the 106f layout the only known one
---
 drivers/hwmon/lenovo-shm-sensors.c | 50 ++++++++++++++++++++++++------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/drivers/hwmon/lenovo-shm-sensors.c b/drivers/hwmon/lenovo-shm-sensors.c
index e5a2e365df91..0f454d08cfdd 100644
--- a/drivers/hwmon/lenovo-shm-sensors.c
+++ b/drivers/hwmon/lenovo-shm-sensors.c
@@ -4,11 +4,11 @@
  *
  * Copyright (C) 2026 Jiqi Li <lijq9@lenovo.com>
  *
- * The Nuvoton NCT6801D embedded controller used in Lenovo systems does
- * not expose a hardware-monitor logical device in its Super-I/O
- * configuration space: LDN 0Bh is the ATXPGD/BEEP/DDR4 block, so the
- * eSIO-style register window that nct6683 relies on does not exist on
- * this part.
+ * Nuvoton embedded controllers such as the NCT6801D and NCT6692D, as
+ * used in Lenovo systems, do not expose a hardware-monitor logical
+ * device in their Super-I/O configuration space: LDN 0Bh is the
+ * ATXPGD/BEEP/DDR4 block, so the eSIO-style register window that
+ * nct6683 relies on does not exist on these parts.
  *
  * Fan and temperature values are instead published by the EC firmware in
  * one of the shared-memory windows of the SHM logical device (LDN 0Fh),
@@ -86,6 +86,7 @@ struct lenovo_shm_chip {
 
 static const struct lenovo_shm_chip lenovo_shm_chips[] = {
 	{ "NCT6801D", 0x0113 },
+	{ "NCT6692D", 0x0111 },
 };
 
 struct lenovo_shm_temp_ch {
@@ -106,10 +107,9 @@ struct lenovo_shm_layout {
 
 /*
  * Layout used by the Lenovo P3 TWR G2, taken from the SHWM field
- * definition in that platform's DSDT. This is the only layout known to be
- * correct today; a machine whose firmware lays the window out differently
- * fails the plausibility check below and gets no sensor device, so
- * readings are never taken from the wrong offsets.
+ * definition in that platform's DSDT. A machine whose firmware lays the
+ * window out differently fails the plausibility check below and gets no
+ * sensor device, so readings are never taken from the wrong offsets.
  */
 static const struct lenovo_shm_temp_ch lenovo_shm_temps_p3twr[] = {
 	LENOVO_SHM_TEMP_CH(0x24, "Ambient"),	/* TD0 */
@@ -128,6 +128,7 @@ static const char *const lenovo_shm_fans_p3twr[LENOVO_SHM_MAX_FANS] = {
 
 enum lenovo_shm_system {
 	LENOVO_SHM_P3TWR,
+	LENOVO_SHM_P3TWR_G1,
 };
 
 static const struct lenovo_shm_layout lenovo_shm_layout_p3twr = {
@@ -138,8 +139,31 @@ static const struct lenovo_shm_layout lenovo_shm_layout_p3twr = {
 	.fan_labels = lenovo_shm_fans_p3twr,
 };
 
+/*
+ * The 1064 board lays the window out at the same offsets. Its firmware
+ * describes three of the temperatures, so those are named after the
+ * fields: SYST at 0x26, CPUT at 0x30 and PCHT at 0x32. The remaining
+ * channels and the fan headers are not described anywhere, so they are
+ * exposed by number.
+ */
+static const struct lenovo_shm_temp_ch lenovo_shm_temps_p3twr_g1[] = {
+	LENOVO_SHM_TEMP_CH(0x24, NULL),
+	LENOVO_SHM_TEMP_CH(0x26, "System"),	/* SYST */
+	LENOVO_SHM_TEMP_CH(0x28, NULL),
+	LENOVO_SHM_TEMP_CH(0x30, "CPU"),	/* CPUT */
+	LENOVO_SHM_TEMP_CH(0x32, "PCH"),	/* PCHT */
+};
+
+static const struct lenovo_shm_layout lenovo_shm_layout_p3twr_g1 = {
+	.temps = lenovo_shm_temps_p3twr_g1,
+	.ntemps = ARRAY_SIZE(lenovo_shm_temps_p3twr_g1),
+	.fan_reg = 0x50,
+	.nfans = LENOVO_SHM_MAX_FANS,
+};
+
 static const struct lenovo_shm_layout * const lenovo_shm_layouts[] = {
 	[LENOVO_SHM_P3TWR] = &lenovo_shm_layout_p3twr,
+	[LENOVO_SHM_P3TWR_G1] = &lenovo_shm_layout_p3twr_g1,
 };
 
 /*
@@ -155,6 +179,14 @@ static const struct dmi_system_id lenovo_shm_dmi_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "106F"),
 		},
 	},
+	{
+		.ident = "LENOVO_P3TWR_G1",
+		.driver_data = (void *)(long)LENOVO_SHM_P3TWR_G1,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_BOARD_NAME, "1064"),
+		},
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(dmi, lenovo_shm_dmi_table);
-- 
2.43.0

