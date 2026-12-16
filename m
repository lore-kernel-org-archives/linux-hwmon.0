Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409285;
	b=n0LhGR7Dq5xF0kqULEW5Syre03O3gxuilVfK/8x3B/esva89koo3P6fTkIluvIHmZuqk
	 Wn7cv/QQmT0WOg6dwteyukWJM6BlrD5imOKHZQLQlJUfCfsgH2EVbdx0+pVgZncIEMzmI
	 nB6Fbbv2K860u8+X+mRAKeJbu3vWqRoqGkGwcTgefe2L9zqh9xINYn+Aj0XTs1tmy9utV
	 4UN50awbjYRjGxAt+q6UeYltTmg7TqzxrQlHy3wXRG682AMNlgUf6rAEh+8IxlxKAhuav
	 3DngdO0uxF2rJDlSuzKpQ6DZzVjBlUHdPSn0B1gCFTtEFBH/EHqDXQkL4ISfV3EBSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=27gQsOBgtkMxm3pys5uP1+gu1j99ZHRGs6El4C9OU1c=;
	b=Jz47m5YUAlpQaZegrT57dveSbAdYsQcMArarm13x7mc6Xwk2hLX9i++Fa4GoFpwJwZBH
	 hTzZwI/CIVhIo+w405V0t3zFpV32x31euMSewEnajFh2BaM0UUy8hz+Z4ULho7eOqF7Iz
	 QvrZnNq5zIiQ7se53mPMrNUPG0XFerWq69faU1XNnCoq7/sW85CAlWkNlflltDnYXYx2A
	 +uEnXh8sWh6ybcZWp+zJdevdG1wnC7Ds3+I5i/opU11YQE3BMW/6cQeH/cbQ+IxmSK2Wf
	 HzS8CyiVG/i5TPkH+d/QXtwMUSu5Wsb9NgAUHJDLMhyrmnHRQa7brKcs4MgK75VRHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=arqHlWCw;
	arc=none smtp.remote-ip=148.163.152.46
Received: from mx0b-00823401.pphosted.com (mx0b-00823401.pphosted.com [148.163.152.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC87606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=arqHlWCw
Received: from pps.filterd (m0355092.ppops.net [127.0.0.1])
	by mx0b-00823401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Ad3O2650882;
	Wed, 16 Dec 2026 08:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=DKIM202306; bh=27gQsOBgtk
	Mxm3pys5uP1+gu1j99ZHRGs6El4C9OU1c=; b=arqHlWCwa7nwjmWzSjZJ5QpPTb
	UAavHXgxIIPcdiob3eWMzsAoKBlxe/cTMwETfq0JQc8nsnbm4s+6jHiGQD6NSPdS
	y0+6ikDjuS9itC8kZwwkgOUfEXXdi2c1O92mtC3+iBjPL3ba0TqhNA0fWENig5/m
	AwTaxLeofRoFsvQAvEotIl2cFX5PM1aW8of9HJpodpPR6suTIJKFSaBDV9k7hM62
	SX5qV0A8GaXHc0a1xWY+OWSJt3f2ZBfKuKRzDssFWO86/6aKZcZ1x5HGghfMz3f1
	4tw2UWBAr1yTtjik6d0/NExZYbkCnVMMzHXbwaQSxUT6hVVmz3pFMYiqrX8A==
Received: from hkglppfpool4.lenovo.com ([103.30.235.221])
	by mx0b-00823401.pphosted.com (PPS) with ESMTPS id 4jhmka5ugr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:21:03 +0000 (GMT)
Received: from hetlppfpool2.lenovo.com (unknown [10.196.132.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hkglppfpool4.lenovo.com (Postfix) with ESMTPS id 4jq6Lj0ffSzltBnK;
	Wed, 16 Dec 2026 08:21:01 +0000 (UTC)
Received: from lenovo.com (unknown [10.119.171.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by hetlppfpool2.lenovo.com (Postfix) with ESMTPS id 4jq6Lh3csJz18W8p3;
	Wed, 16 Dec 2026 08:21:00 +0000 (UTC)
From: Jiqi Li <lijq9@lenovo.com>
To: linux-hwmon@vger.kernel.org
Cc: linux@roeck-us.net, jdelvare@suse.com, lijq9@lenovo.com
Subject: [PATCH v2 2/2] hwmon: (lenovo-shm-sensors) Document the NCT6692D
Date: Wed, 16 Dec 2026 16:20:59 +0800
Message-ID: <20261216082059.61796-3-lijq9@lenovo.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfX+D01pHtNzhsl
 g+5e3jWGGNqh4DZBI6iEndb0xvFtl+Wkmm36V41wJcHGpoeiA/ByibQYnO4Uszkj8W5YKt9kaDZ
 xrXqa+huK7j7kvs2IRvlj7TWsAUSZ/M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMyBTYWx0ZWRfX1aQMo5km3A6D
 CSyNChktc67NYkLHAEdGpWyBzeJz2ij6kJBxozkSzwgiuerdUiV1hIediX6w5Qivc7Xvq6GiLIw
 U23ClMDwEKmFsrrUN2FI06nBVuVHF7U0zYDzqGaRyjNIbrbjXBaRZ1VGM6RNUNz8Kk78ORrO/2L
 LQMiwQPgvIx69lma0WpM0gRgp/9e9MGZ5YKiG01JOgKUR3FSLEZt5evbRGGMF8Xy0ODJFmnijAA
 z+JHv+9UOkYUM9VYzMRFB+1Ko5z7+03eewpMIWpTzFVJ1T0qjQnVGfLrBbwvpXA0IrqnrGXI4YQ
 GA57faUPTTTj3lK+NyBSmXC7IsOUDQGROlrm6/P1zmdKKb/qGyi2HY0sCiFGRTGuKFKv/0cFMMx
 QMAAvObdasKsHSOsDDxa2DmcO1MVTy1hxnjDxBJSXZ66cOUYVI8DmSYKWhHUTpOJ5Hdzf4702K4
 c703ai3Fs+3kqEeJw7w==
X-Proofpoint-GUID: _hpDgFqbzDKHUhFrM8OgahkRLHkQQtTY
X-Proofpoint-ORIG-GUID: _hpDgFqbzDKHUhFrM8OgahkRLHkQQtTY
X-Authority-Analysis: v=2.4 cv=E4VYNqdl c=1 sm=1 tr=0 ts=6b2249ef cx=c_pps
 a=kYoHdcNGVJUooFJAQZl1vA==:117 a=kYoHdcNGVJUooFJAQZl1vA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=rq6KeYSQr_4CDViOXtGD:22 a=8k6WQxmsAAAA:8 a=ggWeI_X8ssD2RXNTmS0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 impostorscore=0 phishscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=-20
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160033

Name the NCT6692D in the description and list the ThinkStation P3 Tower
(board 1064) among the supported systems. Note which channels its
firmware describes: the CPU, PCH and system temperatures, while the
remaining temperatures and the fan headers are exposed by number only.
Qualify temp[1-5]_label as present only when the layout names the
channel, as is already done for the fan labels.

The new entry follows the product name of the 13th generation board; the
existing 106f line is left as it is.

Signed-off-by: Jiqi Li <lijq9@lenovo.com>
---
Changes in v2:
- Name the NCT6692D in the description as an example controller
- Qualify temp[1-5]_label as present only when the layout names it
---
 Documentation/hwmon/lenovo-shm-sensors.rst | 23 ++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/Documentation/hwmon/lenovo-shm-sensors.rst b/Documentation/hwmon/lenovo-shm-sensors.rst
index d4534398ddaa..807c0f0749eb 100644
--- a/Documentation/hwmon/lenovo-shm-sensors.rst
+++ b/Documentation/hwmon/lenovo-shm-sensors.rst
@@ -6,19 +6,20 @@ Kernel driver lenovo-shm-sensors
 Supported systems:
 
   * Lenovo ThinkStation P3 TWR (DMI board name ``106F``)
+  * Lenovo ThinkStation P3 Tower (DMI board name ``1064``)
 
 Author: Jiqi Li <lijq9@lenovo.com>
 
 Description
 -----------
 
-This driver supports the fan and temperature sensors that the Nuvoton
-NCT6801D embedded controller publishes in one of its shared-memory
-windows, as found on some Lenovo systems.
+This driver supports the fan and temperature sensors that Nuvoton
+embedded controllers such as the NCT6801D and NCT6692D publish in one
+of their shared-memory windows, as found on some Lenovo systems.
 
-The controller has no hardware monitor logical device: LDN 0Bh is the
+The controllers have no hardware monitor logical device: LDN 0Bh is the
 ATXPGD/BEEP/DDR4 block, so the eSIO register window used by the nct6683
-driver does not exist on this part. The EC firmware writes the sensor
+driver does not exist on these parts. The EC firmware writes the sensor
 values into a shared-memory window instead, mapped by the platform
 firmware and reachable through logical device 0Fh.
 
@@ -27,7 +28,9 @@ than by the controller, and therefore differs between machines. The
 driver selects a layout by DMI and then checks that the candidate window
 holds plausible sensor data before exposing it, so a machine whose
 firmware lays the window out differently reports no sensors rather than
-incorrect ones.
+incorrect ones. On the 1064 board the offsets are the same; its firmware
+describes the CPU, PCH and system temperatures, so those channels carry
+labels there, while the remaining ones and the fan headers do not.
 
 Sysfs interface
 ---------------
@@ -35,14 +38,14 @@ Sysfs interface
 ``/sys/class/hwmon/hwmon[X]``, where ``[X]`` is an arbitrary number
 assigned by the kernel.
 
-======================= ======= =====================================
+======================= ======= ============================================
 Name                    Perm    Description
-======================= ======= =====================================
+======================= ======= ============================================
 ``fan[1-10]_input``     RO      Fan speed in RPM.
 ``fan[1-10]_label``     RO      Fan label, when the layout names it.
 ``temp[1-5]_input``     RO      Temperature in millidegrees Celsius.
-``temp[1-5]_label``     RO      Temperature label.
-======================= ======= =====================================
+``temp[1-5]_label``     RO      Temperature label, when the layout names it.
+======================= ======= ============================================
 
 A fan channel reading ``0xffff`` and a temperature channel reading
 ``0xff`` are reported as unavailable rather than as a value. A fan
-- 
2.43.0

