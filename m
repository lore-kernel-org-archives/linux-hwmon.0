Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318046;
	b=ZAsDPwi85zEtQWSjgSCTYo4xuoqtBKpQohV3YS2fO0A9dx4CUyi63brbmngP7WbJFI1f
	 Br7+IfVYonB102rXuL8KMjpNBh4NmOlAQQeR2DKUE6LWyTzY+HdS1Jh3mo0+Ob+g/OaED
	 IZYt/uz/zIpqcv5IQZ1K6E5GlfrHPFppkVkg/5bGburMyhlLPuezyTJD/iT1K1yvI1ZlJ
	 Qw+hfti62CwhkFd4SJoq4MEc80o20O9qBwwlodf3rA0zpq1xMJYrTU9tPXRGZKtkQRiww
	 1h4SQfWcdtUuk2fluwNfbOiJPfMhiGwXbIsdnHVog/I/m+ZZ7MayONWHuKqsLUrSnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BQyzE11P9xkw7fbN3NOjYe1dgDWAw4qWMyJQWZHYP/A=;
	b=BAqevtCIjkyHMqWMNDWFxwEBo0kOh7A3pRqxqp68vRiMoIKUs/rV5QKcMh+Wzt4c06il
	 zaBufbwXU9+eoW8dWsQe908OfPbGnwTC2T/bVlCTMOALy5PF6+/Tu90EMtdAdiZr1zUHh
	 riUmzC0V6hiOC9Uc22gNUwGdyEpJar1J/85FaJQ0GGe1ay56hjWpHrCmVwv6i1HQoP33Y
	 we/PC2SR9wKc6ow5P3bJQZ0ZnbqlFfDSFPEfN8kYEbpkxdSpF6tP8+gRlCS+qktsAqcd1
	 t+Q3M3Ds/x0HtGjFT131nyq+Uj+FtiSl1FNxVqCZCtkENejPy8or9dp4utXmRYgFleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=qkvwCyRB;
	arc=none smtp.remote-ip=148.163.152.46
Received: from mx0b-00823401.pphosted.com (mx0b-00823401.pphosted.com [148.163.152.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9615606A685
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 07:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9615606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=qkvwCyRB
Received: from pps.filterd (m0355089.ppops.net [127.0.0.1])
	by mx0b-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GPPf3982750;
	Tue, 15 Dec 2026 07:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=DKIM202306; bh=BQyzE11P9x
	kw7fbN3NOjYe1dgDWAw4qWMyJQWZHYP/A=; b=qkvwCyRBNahBCCx+66W3spzIEW
	Mg5mseuW8UB5tIqh3Lg5T0cRtnK6tyJfE/rcjRl5n9Clz7W3XBFOHxenULFtQgWY
	JKAZ9T8bjaesA1r2yFYEMCfn4f1KTcdcSmAvjxtRK5GONyTwSQV+rxglt0eQeqEG
	oeDCdWzH3Klh0/dXD+k+fQpZFbxMyiyNbBe7z5nezrKRWItjg3xY1ELHahRX4pM/
	/F5fz4GxxJhBuRDkZS8KnO1miyIHWsTTrs0UmD8xEuK8JnMMVC4WKC/kla66u/tP
	D7RI4a4H9tkIhDYoTkpN+TYddRnqmZjheImi3dPImZjQ85jO35Tvpiw+IMYQ==
Received: from hkglppfpool1.lenovo.com ([103.30.235.218])
	by mx0b-00823401.pphosted.com (PPS) with ESMTPS id 4jhjtjkpjq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:00:22 +0000 (GMT)
Received: from shelppfpol1.lenovo.com (unknown [10.122.146.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool1.lenovo.com (Postfix) with ESMTPS id 4jpSYf5LfLz9vVNd;
	Tue, 15 Dec 2026 06:58:14 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by shelppfpol1.lenovo.com (Postfix) with ESMTPS id 4jpSc41fDBzYljrm;
	Tue, 15 Dec 2026 07:00:20 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v1 1/2] hwmon: (lenovo-shm-sensors) Add support for the NCT6692D
Date: Tue, 15 Dec 2026 15:00:17 +0800
Message-ID: <20261215070019.32490-2-lijq9@lenovo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215070019.32490-1-lijq9@lenovo.com>
References: <20261215070019.32490-1-lijq9@lenovo.com>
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
X-Proofpoint-ORIG-GUID: 9EgXVZs01maSCJBuN_uCmft55TIMVwK6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX5Fn02s+7Gf+T
 uOjnO9lz4V9KEW8+6OgHSh3VWVxuaXW8pEuDB2I2rhNmWHYBMhifpGQlcGKQb47Dg5oZbmxe0TC
 NB7bgiM7HrcTCPw+QUxSXICi4Q40k94=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX35EU/EbP8hcO
 YKWAihlPMsMdr0hS5G49fZ8OdMjcMFCqkgEnGsvIVaRG7dEpW3hv759Lrf637xcw3OdsTMLrVZA
 KyEDerIyKQk3uWJkmlQJeUpjPSUECmYMhl9oMwRcAF6a0ZSD3hgBRZWZfuRe9DqZBgQFV90qEKI
 bpsLEqlqvvBJPkPj1h2HNWSj7bFUTQfgDtCs6cJ2WPnmANlMEFYgO7yBxw2IEgwouOlptg1rXaB
 feypJdaG6BcXZUqzoQ/7Ir4XAQc8BXu6KBktCmKl2vZ8VYWEfdi7PT6Jy2GezU/5rkmCVzPOygM
 ASiv3Xy5MM8iIWckyik8riQteWrLqNV4tZCDS+uhlWHkz+0U0eIAeDh89TA6f/ZaewdfUe95jol
 hspbABjKQuE932WbKSNveqVF5O63D9rhuS05wgpAO/QHSv4kydp0AQXkamQhOPnwwAhofkTk1cc
 7qvO/msl5lfKbeV5hcA==
X-Proofpoint-GUID: 9EgXVZs01maSCJBuN_uCmft55TIMVwK6
X-Authority-Analysis: v=2.4 cv=FvWQbGrq c=1 sm=1 tr=0 ts=6b20e586 cx=c_pps
 a=yIlUyoB/d3ZP/uZUHEUQoQ==:117 a=yIlUyoB/d3ZP/uZUHEUQoQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=j7ft8fR0phhCBGdaz6r4:22 a=8k6WQxmsAAAA:8 a=XT4tyR3P8EXIOwTp4SUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 phishscore=0 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027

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

Signed-off-by: Jiqi Li <lijq9@lenovo.com>
---
 drivers/hwmon/lenovo-shm-sensors.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/hwmon/lenovo-shm-sensors.c b/drivers/hwmon/lenovo-shm-sensors.c
index e5a2e365df91..a75d475f2179 100644
--- a/drivers/hwmon/lenovo-shm-sensors.c
+++ b/drivers/hwmon/lenovo-shm-sensors.c
@@ -86,6 +86,7 @@ struct lenovo_shm_chip {
 
 static const struct lenovo_shm_chip lenovo_shm_chips[] = {
 	{ "NCT6801D", 0x0113 },
+	{ "NCT6692D", 0x0111 },
 };
 
 struct lenovo_shm_temp_ch {
@@ -128,6 +129,7 @@ static const char *const lenovo_shm_fans_p3twr[LENOVO_SHM_MAX_FANS] = {
 
 enum lenovo_shm_system {
 	LENOVO_SHM_P3TWR,
+	LENOVO_SHM_P3TWR_G1,
 };
 
 static const struct lenovo_shm_layout lenovo_shm_layout_p3twr = {
@@ -138,8 +140,31 @@ static const struct lenovo_shm_layout lenovo_shm_layout_p3twr = {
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
@@ -155,6 +180,14 @@ static const struct dmi_system_id lenovo_shm_dmi_table[] = {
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

