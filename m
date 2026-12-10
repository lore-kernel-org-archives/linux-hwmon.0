Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924553;
	b=s7sSyK54RkCAr2DhqumgTB64mQsD/nK4mzuRk47q80JfHaRdIPiXNhV0FdqMkb3JUC1P
	 UUjiKnoK4Tk+nbg4YSm6feWyWiRG9e00JDlJ9BoL1A7B0srfwJA/H8BwSng2EOybfCWw/
	 VyeQJYDgIq64AGhYVPRpT8MBo1yGS6actVfMxqve7cFyZiDbEy7BSAtNA7sCiBcW5ZbnP
	 yEJkaHSHfRjcOokIjXJg72R4qdhe3pqvvSJ2eatUtDFa/zVpd4rDrSgvUFCWYGwMlJAnS
	 6acyukzFjDolz9h+GRZt29S7/WPxBO6nHylqWIeXzhg7Dn3Wym6HOBcoY+heyYs3jRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=PudIuo1zPGv4NC4TymN9ZuqG1SLz7KBvNWpNvcJPb+k=;
	b=WomFcneBE4NudJ17Q5+OgHZ65Eft/hk6Tak06dy4lV6laBBHIdwjNp1+lROXCeR+6E2Y
	 tncrCsVk2UMl7k73Bsk7wxnixEC9z4BDYv2hE+zH+TyWwP1+x9FlSv7/rwNxoE5vU1FZe
	 NEcGe337LjCkOFtaNY+LS6LvA9UljqaxNv+F9z5zgqRye7GweRs1ZIkhzH/kg3naPN1UO
	 4r0hC4d+G4/A5EyoCgftjJ4bK8fR3wR/u3TjNj/nyzrkGIfb7YcG7qUbOv+lbxXRJFOLQ
	 2A39uJug9NVFmPjyPVne5e+7HpaFLn9bbdRH9NuWAAuXVw7iK2eUc+PKdvoxoQ4m3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeFVT4Or;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46504606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 17:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeFVT4Or
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso13243f8f.1
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924552; x=1797529352; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PudIuo1zPGv4NC4TymN9ZuqG1SLz7KBvNWpNvcJPb+k=;
        b=YeFVT4Or2+5CAX9ebtgU8RDKtwUwMo2KKC6ab7dX7anV/QWwSz5oLnsLgIxwVeoqqw
         QjA9+5lu29dM1MRlAtzfX4bpdPuCJaFZgpDRxRDHnGhQnUCx1GpV823xEsfT82ppXIvQ
         45VL1vEscZ//BfpMu2vpEiWuorSLCqSfvAX1bYT12WSZCIlBCcu/LWDD2/wFFzsa2AXg
         hIT/RliGNExsspqNo51Bw+7UVck5u/3z+S5evj7D21x+NqhQ3OzLsS0HT29AN0x7+z35
         QRBSpOC8QT6tGBq7CoK0eKwhRKKkbhNyNEcu3wn5WTEcHXz04hfWL6nSAB2MVUVbb9/v
         lQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924552; x=1797529352;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PudIuo1zPGv4NC4TymN9ZuqG1SLz7KBvNWpNvcJPb+k=;
        b=pZmr0gddj4RkD7pSceoYPYJo7UWNjeY00GXFxRtlYaAs/nQf+UVR/yuaa5ygFi1dOK
         3dpfIixFWly4M3SAwo4VupetW3yDfi/7IgIm6j2JjlrQOrtZtKuXRHGuQqPUY4kpViRE
         pyVzZyiH/vbNgz8uWj1+kEKIKzZTU63SRxaOL7lDp9Bk7E2ptQQq+4jfps/U/dm+s9OD
         b5MKINWzA+Jf2jhQ3msG4W2w6bDQ2v8KrTC8tvDAB97mJqj/mlYuFYSKEWhWjbcJq5md
         RPOmhiVQhd6xbeQvV2NVpjIZyecmAWWNetBKhh6KvorhK8nJ/HX2E+28wqgaShXYZsgB
         XFGw==
X-Gm-Message-State: AB4q+uGjkw2nwlKUG8cmlb5Bsga46Y/8a+l7pPezGGL43IzDEHUWI5qB
	t/Iu0RJhBjoItGHL8BKqMtYGZXxd/h9SDm7S8je3pYR0lhlfe1ms1iOfXiDlPMuI
X-Gm-Gg: AZFdTZdm4CXqwMSIW7Ev0mpLuNpfm+eIwavFl1gPCDJIg6bgXNCxbPU4eBOh6AkqPRR
	xUvPBNoWccR3Pn3AA3eWv/lRZlW4rxNFwTpECFVVG6A3x2pZUrQa8vStHwFEjj47LbA4Hv4kWPP
	5jK6zYb/1l/ZxIxHiUdvxmfvutjyABc6iv9JYoRf3HSZkjsCixtCa/dGfQyVZltLNcBaGgryviU
	gGv6sP3OJ8ym1nMAzIM96WkRVKzjFJjpG597EWZHdEC8SwagaIOGzaIaJQhRuQKSUITfBkb3rCJ
	D0rA4uJCAbc910X9zZItTrdwhtGlZ2S0iz8FkBQjjAUW91tlpo3+xsq6fOswMp19FldkO3P5r8E
	KcRJ4FVCq2BSuv9fX7ElSnFSwkLF8ieht5EfrxQ+SVJ93aCMK+HwD95AUgmeXuku1RJmP5kStYM
	7ZXigfNSAkg3RvN2RIL41Bk6wZuzzS8PGW3uafiVC+TmDpngLGQbV0SlJwzxvOmU6HWDbEg1ASk
	0rbE6HjNTdLEGmkQLMx0C8LU46TiwiALCo9vSVrv0FIO6/3zJhxb4h6lxBLaTUdxDeHiVBvZrd+
	R0aMbnYg/PGv0fiYUDSMPeC3Zdau0kyAALKjwJ7dv0z3wYvB22g=
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr11388290f8f.15.1796924551541;
        Thu, 10 Dec 2026 09:42:31 -0800 (PST)
Received: from smtpclient.apple ([79.117.25.238])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1993sm14059157f8f.41.2026.12.10.09.42.30
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:42:31 -0800 (PST)
From: Mario Nuevo <marionuevo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: [PATCH v2] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
Message-Id: <BC9B8557-1ABD-4CE9-804E-E437E1D12B9F@gmail.com>
Date: Thu, 10 Dec 2026 17:42:20 +0000
Cc: linux-hwmon@vger.kernel.org
To: eugene.shalygin@gmail.com,
 linux@roeck-us.net,
 jdelvare@suse.com
X-Mailer: Apple Mail (2.3864.700.51.1.3)

Add DMI match for the ASUS ROG STRIX Z490-A GAMING motherboard, which
uses the same sensor configuration as the already supported ROG STRIX
Z490-F GAMING.

Tested on ROG STRIX Z490-A GAMING (T_Sensor, chipset, CPU, MB, VRM,
CPU_OPT and VRM_HS).

Signed-off-by: Mario Nuevo <marionuevo@gmail.com>
Reviewed-by: Eugene Shalygin <eugene.shalygin@gmail.com>
---
v2:
- Reword commit message ("sensor configuration", drop out-of-tree =
mention).
- Collect Reviewed-by from Eugene Shalygin.

 Documentation/hwmon/asus_ec_sensors.rst | 1 +
 drivers/hwmon/asus-ec-sensors.c         | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/Documentation/hwmon/asus_ec_sensors.rst =
b/Documentation/hwmon/asus_ec_sensors.rst
index 111111111111..222222222222 100644
--- a/Documentation/hwmon/asus_ec_sensors.rst
+++ b/Documentation/hwmon/asus_ec_sensors.rst
@@ -54,6 +54,7 @@ Supported boards:
  * ROG STRIX X870E-H GAMING WIFI7
  * ROG STRIX Z390-E GAMING
  * ROG STRIX Z390-F GAMING
+ * ROG STRIX Z490-A GAMING
  * ROG STRIX Z490-F GAMING
  * ROG STRIX Z690-A GAMING WIFI D4
  * ROG STRIX Z690-E GAMING WIFI
diff --git a/drivers/hwmon/asus-ec-sensors.c =
b/drivers/hwmon/asus-ec-sensors.c
index 111111111111..222222222222 100644
--- a/drivers/hwmon/asus-ec-sensors.c
+++ b/drivers/hwmon/asus-ec-sensors.c
@@ -980,6 +980,8 @@ static const struct dmi_system_id dmi_table[] =3D {
 					=
&board_info_strix_z390_f_gaming),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z390-F GAMING",
 					=
&board_info_strix_z390_f_gaming),
+	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z490-A GAMING",
+					=
&board_info_strix_z490_f_gaming),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z490-F GAMING",
 					=
&board_info_strix_z490_f_gaming),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z690-A GAMING WIFI =
D4",
--=20
2.47.0

