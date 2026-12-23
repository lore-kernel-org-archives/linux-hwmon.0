Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028478;
	b=DKxompqugH3uKMk72/o7eL830w++BunE145uKqzV7dKtwpi459smWi2h/kgl1qU7pcys
	 tEo9YkrU6y1/67MCn/FFb9eRDev2IvyFAgDOHpVAr+HJaFzgGlVyp0tiTITCmlo7GcV4k
	 2kqUYebeBAQQIjWRPyco3b9AFWWADC/ispXFmlMvBTBY03F1NLvYqQ6ThKbhh8HyFnxM6
	 y99iYn3kXxV6Ine/6HKR8rswk7v3LMkVJpdE+KWbKJLmcHaoZNHfZ48Z/r2djwRH2ai5z
	 KYhbp5qrNGn9vRGHg6M5CQuUHoDTPrQ8lAufxtjngT2flRoajDWb0a2ltYCcLRW40vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
	b=iaKKjOXMwt5jbYjPB+BndA3xvRV2VoyBvxh/WXddRWmlqWM74wb8bQeBIxjZDqv5MYpa
	 iePAdKNP7A9FK/Bqo5HGNzqxHlEZHWvuKXtjl/XL5ynkvkVnwR26d+BLeiB+4Db/fYKz/
	 MiVVbC5oECMCq+8gEg4/Yc6UE7uy2VY9lMtllV3QKno6pbmlmcBpfh3ppH87icaDGJOC9
	 eNUJ4nG4pg1LCWKRnlkME3VMXIVFL1PkWn3n3l7Ri3wcBiFqsgwa3x2TZrZScpqTE8YF7
	 GBuZuiAvRVjQHSXaCuyJLAGdHnsUwRiGUavodXrb+0Q2dhfNRl5MMgt9FsteBNV4KMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770A3606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566b9e2899so292129466b.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028477; x=1798633277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=ww6qKmSJ/ol8cNmTYOxafHQ3FTlBgxE13tNy6Uh7oj9G93h1JJ2WHq3I31wJckW9cW
         dPn1W+kx/blzKq+VUvFuQOYQJMO6aJTMpirc8xdfUgiA3LageczdZOClxZyEsGHNAMf7
         QnKYsHZRZSriksS0pHVHMQNui8vg4FhgaPip6s9VhCkMmTJHeN70YW8tY4l+SLwunHEk
         Ej9baU0yT41WJD2IDimLnV7mkb7utrFbZ97U3xT4vAgyKWEXdUmDaGUmrof/M46Jtpo6
         8A7ynqfG3DTjWfA8eJGc/UAQ3r7RmFnxff/Px0vavk3Gk4+ammYQ7nwlO8NiXGUjLben
         5YAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028477; x=1798633277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=tXUmVesLDSGLU+LUsC2qIhK6MtOlUHdQxrOq9kj5FS+DKIP9mwQoPu6VFWXFqElyuo
         MD2XuaepFM2XzOto2gDW7yaduKHMltDM1eDWI5pkHy0Eno0x51UUYgUUamGNii/xSPbR
         yiIB45oK+xMhoGkFXV6ZaVUN7bZsOVr/YrFPQNt08jLDy7HBDhqK6RURVdhEU3BC8/wP
         9RtgEOsRsKuqbzqIH/v5TqiwVv5+tv5dONp6ya4rE0/ZodFgnuO575VKTRNuG4WZtkGX
         Dq/uE8/RH6fdmZNsCb2sGt+uDRdaZA984JY15AbBSdk2C8BQj21s5cixW53HrLNGALgV
         6Glw==
X-Forwarded-Encrypted: i=1; AL+hErGJa7ba467ypdBcOhDp8MCk8A0jTXKMOmrN6Ls04ADsuxlOFUtWw/MSi8QcN996eogOpzKuwvR2905qhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUo7lYMV8yD7NvsV+sjEO3uFDljJS9sbRhJ368CuVUmSgoK2Cz
	V3C0rczKE9SzqaO2krBbGamTQiqS8Dfi/PcKiWJZE65EHXfy+75qyBLuKgwOfg5yCg==
X-Gm-Gg: AZFdTZcT7q7yfgsOZAbvV2uTExzzgzRbiQmvQRS9bZCD8nhPgjD9D9hveyu4yNfRlit
	YJTQQVIHp16vgWCU/mC2NY25tIp8rRFr+5TMqNqaAKB6owvHM47xWrc89lxWAbEvAYTnMfB//xj
	5H31CiNaz7LTqSFVHwELweUL1jGKn2BTo/da4SLiFADo5u0/i2M50bUSTeDL/rh3MdeW2B1uQtV
	i1ZHzAFryGCrEFdZmJdiaREh74UliKkag92Oe+KhqXHSZIkdxNnlwqmWAWk2f2vGhPo3FOGyFWU
	S5OrhAZJBhASUrgKzUEOu7ORwKhicPsjicE2/JWUQrBif/mDlfO9+Gi6qCfQFg6qiPqsXq/OrE+
	B8P+i7v5r32nDdR+9UzRvO0ILolpqlqb4efi+sOIMcob/K8S9DGX3VeXu09qsmSuN2Z5d6HonAG
	38vGi6Y9+/655lMx8Q77dPqm/EAj4lrxRIcbcw3Ivmk2DsV/UVCvTv63m9EzLkihkppKieu/xys
	PsflMKMjREOAjOh9/BnS7M0ItSF1giEIFrRStwy8TSqDEgXRRGAJh0FvVe5H8Y6g5duC4EcR8V9
	WtCGRziSEDdYl7GodmyYWIHy4YcvOQy5gd3YWqZ9U8weQtPpNVenXPCxS8mTjKi2dHANc+CdjjE
	ketKmdwRxazZmRacb4zTWScRiB7iXPdtw45UZWxCYZogYd2bIIoW4r4ZqRatkPTWGsiJwbsxGUK
	U2So03WlfcGHnTGiKz0on/hgeKdI07rXM1nCa3RaMWmWxBlN7Dcfe96/TzGcCxsh9TcM0AvILZT
	XcAX/2QZeb2YqhbCXMqHVm8Twq2nX+3M/RF9a4u4wly5kHEpA6qr2W36SLrYX4VCkWlTtalNURv
	LcXVBRqynigcdTnjZujgV+Nc46LVuaU8LA==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id a640c23a62f3a-c59ea819a46mr369996166b.26.1798028476677;
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
Date: Wed, 23 Dec 2026 13:21:08 +0100
Message-ID: <cover.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

1/7 and 2/7: a radar hit that the firmware reports during a channel switch
is lost, and the AP can stay on a channel with radar.

3/7 and 4/7: without hwmon only the first radio gets a cooling device in
ath11k, and none in ath12k.

5/7: after a channel switch ath11k sends the beacon of the countdown on the
new channel. 6/7 and 7/7 fix two cases in which ath12k, which already waits
for the new beacon, leaves a vdev down.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an access point that goes from
channel 36 to 44 sends five beacons with the countdown on 36, and none of
the beacons on 44 has it.

Two posted series touch the same code. Hangtian Zhu's 4/7 [1] gives the
radar event to one channel context, 1/7 does so by its frequency and after
the switch. Christopher Griffin's patch [2] sets the group keys after the
vdev is up, which 5/7 moves to ath11k_mac_vdev_up_after_switch().

[1] https://lore.kernel.org/r/20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (7):
  wifi: ath11k: report radar hits during a channel switch
  wifi: ath12k: report radar hits during a channel switch
  wifi: ath11k: register the cooling device of every radio without hwmon
  wifi: ath12k: register the cooling devices without hwmon
  wifi: ath11k: do not send the old beacon on the new channel after a
    CSA
  wifi: ath12k: bring up the non-transmitting vdevs after a CSA
  wifi: ath12k: keep the vdev up when the width changes during a CSA

 drivers/net/wireless/ath/ath11k/core.h    |  15 ++
 drivers/net/wireless/ath/ath11k/mac.c     | 161 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 drivers/net/wireless/ath/ath11k/thermal.c |   2 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |   2 +-
 drivers/net/wireless/ath/ath12k/core.h    |  13 ++
 drivers/net/wireless/ath/ath12k/mac.c     | 121 ++++++++++++++--
 drivers/net/wireless/ath/ath12k/mac.h     |   1 +
 drivers/net/wireless/ath/ath12k/thermal.c |  15 +-
 drivers/net/wireless/ath/ath12k/wmi.c     |  12 +-
 10 files changed, 302 insertions(+), 41 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

