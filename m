Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028487;
	b=BAryvcA2CBAlSy/8wP7J74zaWw3cSd0raxAtr7Hijyva6epazLL1IibO1NdffYLNS4Yn
	 E07bK2ZT2fCUTbaQQi7bWS5BWJ8GI30uXGJpLsL0i4oiUMbmIG8QYjKGakAG8Mp2cQhHH
	 wLdSE0HgLIhG9Kf34VagPobaDIRqXuqCL0HbaoBkJJThCpeJ6B2x49tnxqebp7W8AFJ0I
	 8HJk3nLx/Rwac4kM3ZXDCyuagS2rMx0ew0zxP3+0BOUk4cJiPHIkWHDucDtiabkr2TTvf
	 KKbL5kjJ6wDGw2Nz72x6PHolvAxvc14b19JyIIovUASSuVBnbSyXR9QxN2e3aJ0ighA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
	b=VjgH++pjvSraY5DHxk3fjTAT4rjWJNE6BQRxuciFMUSX+x6geaxeRLtXb7NSr6S0NISl
	 monasuYbvdvkfXu05y517crZsuLdXXC2fPjTz/Mc12qyixEfhCi7kijsOLA+9A7cS1p4S
	 6yzFn8ISR1GFnbkf6srbzSNAkFjeIJ9w8Pyx2gkTzrQCCJqSBjrDdGTgPCudCJWtrIXFU
	 Qx/JrN/ZO4oGZu0y2CP4pZrw1t7qYAYXu363MVpCelMYJkhr5sxDR7I0c9sqqi/n0fnkG
	 n5zx+MBVnYkqD6piirzycpYtRo5d1+slNcUQA3ycE7QVx5oko2WvtEF2MuTko48RLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6E860A2609
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6E860A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276534866b.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028485; x=1798633285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=DaH4y9gWw4HcByDWgnbbrPeTjh+d1/mFO8WUfau5IT32cudVdknZVcqYXrtcTAtHoo
         ZuVS8aEyZcY1ep85CMXBenWZv7iwF+wZqt4vV7g3B1W/p/GmCXmvwmrzxDtCV+X2n5Qy
         Unv+HWNQsZtJB2BSj5pmesYjbVJy+9YD7YADB9QnkKl1rbbhRigMOIkbFWNLMM24vkLd
         /tQbSGyN4wS4mpURE7GNON2xvffnkgNj3kBb6Wfsi9LtiPoUpy/NOVp4rxJ/JHrAFfKl
         csrSiNTNQK+0noYR9F7kTnmlGfX46PLnoNYBnsOazupxKAVaNjJkH0BC7t2iL35b5XFH
         xO2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028485; x=1798633285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=CVgT41Wc6/vBNOEq4DLcUhj5jiiRZ9K2qBI/Pq5dh7dTMeIHkknx/VqdizEIFISkhX
         0Hweb+Xnx1u5zIoIWN3B/J1RXxzeqeN9KbNnAI1mAzidXzo/aGzEAWhxkQAXY8ww8VH+
         Y+6lIzeYjcAT3RgsvOiDaCjUjTJ8vrKLlSwGTNlJeqy7BR7Dhl2tYjHhgWzXkEXdiXkW
         qYqxw/ltHwRzJalGKBt/O5ArLuHBaZOLQA08xxm/ndzqwhs20FRBEjU/lTjrNi2Cst2q
         Oc3Ch5oo/STL7FtaDmiiXqqQ+VircvegIbGDsX3kf2IeafI4pECxPKu8j4Wj9QDMzoyr
         fjWA==
X-Forwarded-Encrypted: i=1; AL+hErEAzEtVGSCKYKbNkwfVepOp7Tu1CLTyzSZFbdd2otTlXZOI9Vlu+06KSYSAWzIiGBFqQ/QUEoYp3h+G1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfUlSErDUalZHKCnRsKHhvqTs4WChqIuFeALZA/9KVr4AjkmLC
	scT9P79b/ReggZdqM4VI9XQqEmKG1Q9aJ8tXvokgetQzUBWUZwS11EhUH92jZE017A==
X-Gm-Gg: AZFdTZfpdxpGuCaXBPyyiOzGOUFnsBvidEep2BXTEi2CHz1FnTPaME+LDF/SEOK2j6e
	208QjraTmeBbqJF1D7U+A5ZwMWtb+uMI+qtvs0onDjSdF+mk6eYRXDvbAYZwJuZn7cEN/mNFJgy
	q8GnJqIqOinu/MpxrANJFUq3Pa6zbPFWbTWINoj1N+Em//0ShXruG+gmT51suZgTMzuK+Bg20KK
	nNZ6UP7POSoyRFFW2A4oMof7QsO0S3slDQkBOXdKYAwWsai2HRIRUtmX2dv95U+TFtJEpvDPldr
	2GRWdoCdyHvfwLd7yNNCZcZUNl2Pa6UHAwg1/QuVP6XYBaPat6R7JL9smTTw0LjxfM9cGqKBkgm
	0h1CM7/bC4QPm2cAXIGN6Srw5k/M/t0w5hxg74h0goZmKXPwAet3VW56Qu+3cRnU4E0yAGF6z6V
	XZztfrjF8h3arU113gQVXITY5LkT3K2q3NGSI8lBqagggLhS+jLWQKVkhJLu8hP1jBGHeBrLJd7
	IE/JFqSsmEFpw30gPAM6MpYSb294E/teq5ly4S8CP3vvBj38mbsdl4zeiqKfbwtDK81GW1m6cty
	RJFxtzp/y1MiTDrUuRVOvffIjDh2QRyr1Szwz07aHGXqsL7UjKJWOJ6USuvcyBZIP/qNUgjkEZn
	iqLnYE/ecvCsHGO+mpr3mqNKBjYPaBYcscsYXYbVc2/dNlcSLe/rFueM1pfOxIhAOMM/kPFeeA4
	iVsZ9WoOMVZy0Ognp1GHANabuitxjkvnJQcOQ62xo6y7p4SwjNba10BmeCFfK2mtOQFTNSN+AjO
	GbuGTsUAloof8lsW3rxr4683inxD0D4ZAnTXHRIL1eltskHweIJwME0yx8dJ/rXg9fZVKPaOGMO
	mR1egoIb91SJFwKFkr/+8Y/BvmUa0hGwXQ==
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr366519966b.13.1798028484953;
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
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
Subject: [PATCH ath-next 6/7] wifi: ath12k: bring up the non-transmitting vdevs after a CSA
Date: Wed, 23 Dec 2026 13:21:14 +0100
Message-ID: <03ce8e600a5102503522e1f80502c4720efa730f.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

After a channel switch the vdevs of an MBSSID group wait for the beacon of
the transmitting BSS. When it is set, ath12k_mac_bss_info_changed() walks
the waiting vdevs to bring them up, but passes the transmitting vdev to
ath12k_wmi_vdev_params_up() each time and then clears is_csa_in_progress of
the waiting one. The transmitting vdev gets one vdev up for each BSS. The
others get none, also not with their own beacon update, because the flag is
clear by then. They stay down after the switch.

The walk covers all vdevs of the radio. A vdev that is not part of the
group loses its flag as well and stays down, too.

Pass the waiting vdev with its own BSS configuration, and take only the
vdevs of the group.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b5604fa08355c..8fb5f740271b6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4995,14 +4995,21 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 		arvif->is_csa_in_progress = false;
 
 		if (tx_arvif && arvif == tx_arvif) {
+			struct ieee80211_bss_conf *link_conf;
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				link_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!link_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, link_conf) != arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  link_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}
-- 
2.53.0

