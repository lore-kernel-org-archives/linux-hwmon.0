Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923366;
	b=3rx4RDxvvp93inL5FNee1wHw8+dESAMbBRa1o5ynP6NW59btEFQk+vWmttFULLdeFOdK
	 iUtM92/XWzYgwo4xNQMe9xRAKC8egUrjUiCglZ8IWbyMktBPIlm9TC4XMY1Xi3vKgMJJQ
	 lNo9figx1N1wTtAjhcalpg+p06iBfMDQ6RjuumdD3Cb/wmPQaYH/dHZQ1wWb/Gu7HUjLL
	 UWpBlSSB7uRQcp2FIAvKfo+W7vZWZQqIDUnfqSuKTadEOtvsNWfGQgqsVd23eYk32fQXQ
	 p9Iph6lC2M16ecgqVxB9Y5dolxQnLl/uq3d9Vtx5soHMs5r1K0/mbPJxCiQYnnSdq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=ZS+v0G8CV4TfPX6OYv7QSWT+rjp0Dwfvk91nHSyYQlM=;
	b=VCwtZThhlN4P/lICl1kcg5d4VQUVoZHrKaDb8ODr77FMt65NFcd/xr1sOSk8w0YfIfqV
	 ucwEPMevBjyAoYndrr4HGrFLjsa6alxMk4tTwa+nGPBj5KBYvfb6nefka3XuhVvA1r874
	 QXHCY7pUvwAn2c70ZOTlX+sh6s6weZcSebfqqJyoQDY7d+Mfsj/yC+YCCTzulj4Pjdki9
	 sCbUJjtRuC0uFB1u55z9ZVeEQjX2bBySTWrjWKI0Wi7J9p4+T5vG6vL92algdMrr5RHgJ
	 415QdNGgM9Ztm3KuvxLcyUoDo1h1uOs786jMjMddQp/tacBUeYOfZlKxH0pMUzk4DsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATKn4SyX;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7916C606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 17:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7916C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATKn4SyX
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1436704f8f.2
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923365; x=1797528165; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZS+v0G8CV4TfPX6OYv7QSWT+rjp0Dwfvk91nHSyYQlM=;
        b=ATKn4SyX2FBwco3pPnw9ER/fxSPLiP9pzIJfEHxs5q9x8LewXR1n5A8BB6V8/jniEZ
         2J/OUGML1fUXW4zzszP2YeRMAyFsV2TBaFGHixcl5MB5Du6qU5iHA3qyS6ZV+Jb1mfeK
         DPqctGhV6WlSUcIEsXQ7LPQrpyU9Tt5Ki1H+FL1gQMKCHEp5xr30htVUeflP7EkcUjTb
         TeGmj1Wfa9DAiDDOdNzgOkcUjMuPgtwbspHktAi7Y30jPzO3tXFurQQSMrcGWHk6i/xK
         z8Fog4MREhj3izYbvbXYj5AkOxkQ7OEylvDMlDKnt3pdB17AZZF5akWh44nMvvk8k/El
         0bow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923365; x=1797528165;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS+v0G8CV4TfPX6OYv7QSWT+rjp0Dwfvk91nHSyYQlM=;
        b=j1ObemAY+MLrJ4XpL0BvZRy3fBGo6LyoNa6UYzOk44LpPeqgdv5xZPPyifGpcSwHB5
         TWWLqTEJ/DR6hLc5HV9aDgnqqscVbRVaYFmMjVE9ULl7p5FFJCAUfkM6dcGJJdiPXbKI
         ReaMSwb9iBWozW4Hj7AeKimE9DNWXeFdQck1W2PjoxvsJl85NfQR3MJrrrpwbWYty6sB
         SxATLDOEPQ8B5F+JriKJdRC+AQJscMl1RYFVgyHePntbNc0wc4G2Rwh6/jACya//drCl
         4nEjLfc178Ol/c9BwJjDkWmaLBDtmeuxfS9gBT+qXLGkCD4rV/+BwxPhWHXSl14tebgm
         Ni7g==
X-Gm-Message-State: AB4q+uFXj+VYgzsGy/ywLj8NZbfCDouoHYXyDoKnRG5e4SFCtgoYjW1R
	Wks1TtGbLMBGh4wNCLIS+p5G/RlrvIoSazOYkVfkadAYpERERezLctFt
X-Gm-Gg: AZFdTZelOUtAWwgsncOE36R2hJnUSIJiM0crUppiE0Vc5lJhlpsUq5PcJRWSCR0yted
	0Rl2BOCo92PX+qBcOwy5nS71fglILPB08dG4kqfSQFqxU6tN4VwE+m5IqS6FbEMeAiwKkfK9D1N
	ATXvGTTV0D9q00uvG2SozDQXNsU4wtxd+dp9arjhoMeNFqzBRFw/mviDhkTBr/zOqC9ku7jFaFc
	Ip8FztSgkUNYIa4dsu9dO3VnXg/AY6PZzc3aMWKyt2Q/C3bPnD49ptfD6ZpTqWw0/QH2fkVpjll
	EL2ck6iykwDwegzp+vO7GoFw1E/aHfjD/vHYsmQ799wecuC5el4Uc0ePShzIomm1M07KgKXRlQ/
	vxYpLJ+AVGk51Bo6KzWbdPbiwiGof0EYWL7wcvrjpSn4sOd12fGlWHaeaU2ZL2h2c32lkEYDWgi
	dYc5TcUhuEYyMm4i7CerT6XG3pukwi0WA8RCFQj4OIv7FGjuTnFIVRInz5seDZX4UF53SF1qGMU
	ZRNO214UfTRE+szSitfXPUvuIAkgmf8A7asdpCnX4aou3yLJvoyvk3j9Pq7F0evHZRbL9wUxbJW
	VIZ7w5ZRrZqh/rg8FSmIC/Vcx2BlUJWGELJ220P3DMuV066EtpOukWvbhVfmY99TUJHs99Ho
X-Received: by 2002:a05:6000:18a6:b0:4ac:7595:6f68 with SMTP id ffacd0b85a97d-4e0484b8163mr13175992f8f.36.1796923364726;
        Thu, 10 Dec 2026 09:22:44 -0800 (PST)
Received: from smtpclient.apple ([79.117.25.238])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14831231f8f.39.2026.12.10.09.22.43
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:22:44 -0800 (PST)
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
Subject: [PATCH] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
Message-Id: <50C235A7-E60F-4C18-B775-F0FFE45E4DCD@gmail.com>
Date: Thu, 10 Dec 2026 17:22:32 +0000
Cc: linux-hwmon@vger.kernel.org
To: eugene.shalygin@gmail.com,
 linux@roeck-us.net,
 jdelvare@suse.com
X-Mailer: Apple Mail (2.3864.700.51.1.3)

From: Mario Nuevo <marionuevo@gmail.com>
Subject: [PATCH] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING

Add DMI match for the ASUS ROG STRIX Z490-A GAMING motherboard, which
uses the same Embedded Controller layout and sensors as the already
supported ROG STRIX Z490-F GAMING (also verified in out-of-tree
zeule/asus-ec-sensors).

Tested on ROG STRIX Z490-A GAMING (T_Sensor, chipset, CPU, MB, VRM,
CPU_OPT and VRM_HS).

Signed-off-by: Mario Nuevo <marionuevo@gmail.com>
---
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
2.47.0=
