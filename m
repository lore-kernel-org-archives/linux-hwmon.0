Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028488;
	b=n0uOiwfNXuCfLm07WejJyt1zpxVTscNaZM/1/2bgtMaB4pkD/6ntX64VrOiD9Qwa/Cia
	 S0Bh0vJFRyXcMEfiNE3p7Cz2EAHM8Beq2T76azmk6AbLFijvlScz0KXNvQnOYyzGk+xUG
	 GGIfi3pRdZOPaYgsarFSOQ8HX/RRhiVgNUpoGx0Mfn7VoTUnifWuMyKUJ+/TfPaH8hntf
	 HlWoEStGF4Z2+UQW61jES6DaHlBoEN639OMM1aGj55kgeDiFhMgWo1F0cqry3rNr3uVOy
	 KYy1huxp/VSKnA1x2P7LjBHPCyphhl1pFwDxFauF7z94Dh61z+2F/YgLlI7jSe0hOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
	b=qiO+XYAKWyaB/NAnfYquc9URhZQQsWDvpodThbwXffkOWUIHnV1El9LRcakQGXZfxZAX
	 JINxhpilLGAeWL/kqVbX8+M0aVpBghSNRJzw+9nLfEfg3xBuIbKU9gzoeXRqo/KrtZrS1
	 xYHCSK28smjYDyM6vlKCc2qO7naLjmmqy04zp6G39gSFZmO4Lp16PwZ2rubA0nmQWvO0A
	 Q5qyw4IahnEQSyYM/7ItR2kI+aRwESK/Oxll2JQpyilhe4fWaeqT9Q07e/aLCZ4JCk+jA
	 GV4AeOMb1ZGE0ZaICwKz6NsE7vhLWRCUhXcYBOBY39LBzFpOScxNkoBE1/I1VMkjRRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMacdFgm;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B434E606A6AB
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B434E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMacdFgm
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599d98db65so239245066b.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028486; x=1798633286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=MMacdFgm7St/dj0t3kgz/VHRS86Tvyko4K678ChlH4eQ3xRNrEDGxRA39ROip37vZj
         8keJZmzSkOD/puXh1ng9E6lTwj3zoLCpFuoV+6uU4K2Pp7ZSSidwsYd639VmBcxF31yC
         5Fh1UmqGNPsWCu2ws6CrIZoyC9zQfxV8bkZ2+C8E12GayEghusSG7+f3+Rn4krdyV+3l
         4cBabnGPfBGE5cf1RN+xqNDBlLKMDzA0VpFKTBtxcANXwQMCRajbr5gCjg0p6YpPajh9
         Vw7p54ePVNVlc3ez78ACaLAMiQ/+9/9htkBXXl/go1lsB/McvNTvRwixl1kED8lyqNmB
         BL8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028486; x=1798633286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=Kt1loXqwVIh11rNoVYevQ1Sa2vUrxQ2bIIwOdmvCWVTt2Snr//R6TWNyF+yl/OZScg
         1hTXI++uMZyAM3ze4s4p6xFxMkSPOSoNf2GHQtQoR1XboF64arKYkySLLWuuoVp0/Pc2
         lrHhS45PmZvUpNjKUwi7gtj2O6BRiD67FfpISRlMdvtqSSai3zJ/h+bx6AV7Wo7hCxJU
         M+s2L2AzmrEcmlVnnhBCWd89hP95Tm/4FRNouNW44xtXvBYI8gsicfqcotOpSm8n2eoV
         kIs00vYYYr9gzD7Vd8FeNvArHtIFbGdadZhb61FIUUVyvJ1vL373qwCyNTEXLrgYB4e1
         7BWA==
X-Forwarded-Encrypted: i=1; AL+hErFexeS8fdsRDWIfYt7ufnRULlUMIb+fYKExJM5jRCXzOiqh/pgBXlbk/a0/nqNPYKzXnj261/VmABoU5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHL3Edoa6AAvof1XUKY+Ov4kDq6dqv1Wl4n6WxrEeReQ7W/k3n4
	8aW1/EAHUP529H5+0xEBCMXegippTsfoOR6NQUzBb38ZbGCKL9Sdtb/keFzHiCXcUA==
X-Gm-Gg: AZFdTZdRrJNwuv6p4onNJ1QSBWStJNmuofAqm5gDlnFkT+FHHszsTV+/1bwoKMVUVuy
	I0uDwh1UYNPHkWwCyubE4Tk4FJze890XALHqfKe9HUEm1r+xr0DnQjcoQ8TT4PNOTdgUDksCJyr
	BFlbmFI8Fux5Tm6abJ0ynA149AxwnJaRjPr2pgZmEnPy7lVmqDpfhjvhAEvlAn5s3GL9mnlmNuL
	wMVoRDuKx+DKhM+BfaXkcdT2bWRiKN9GTGNJtedCw+8WFk5VZCdn9Qj0v9Nn0KxJ7n/geFlS8+S
	TTi6DqXomLh1vN4SKYNuPemlYpbvhu59KGXvKJXv0pRurG8OpHuZccYAgkoBHeD+51nR2SkQgka
	PNiPHQ2ZCsc2PiEIqGrGP4MQ5yv3Ob5P8izjD3RUXBaHs0H1N5k8/atpqwX2tfEoYEENP4+iciA
	CZUuLLUoQCmpWpVg6zdH2uOaNCLU7pY/eADXSM3+rjfeT4/LoPuc2oP5EI0AhSffaJQSVnItdph
	Saj/IOwLuvwrx3F1B+lVlQAV57sSK25rNNgogERFrVBJg0K683gB/2ZcDOXQVx7IODzWCmleShF
	DLu/oAdnCAWO39eFvrKYhZ0Ajn0Uwrecd//b9+LETFKzYYRMhicBVB+b5c1DTlbUIlm61sWvAaa
	lkzgzlqKl2h6q6nxV6+Zjj0GMCsDbRbVElhpnzbjwMaaSibcVQqdXn8D2DBbJFxAXWEmeY4rd6x
	K1tIjdiM/4slvIkx6imgRB6CKm4PqGvMYuNOTH1f2IHuANN/mptSsKmRAufPb3x6Xf5OfmRVY8p
	wMq3EMlVjP/rSCyAYtwHh0Pxm4KNi3UAIy2hmTWsfhJOFyXdhpMO21lcK72W/hUyJwwkEk+4Zby
	Lnfg5M8e0dNqb5/P0/e2TeAoVQCt4l7pYg==
X-Received: by 2002:a17:907:2d86:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c59ea82a18fmr365411266b.33.1798028486082;
        Wed, 23 Dec 2026 04:21:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:25 -0800 (PST)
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
Subject: [PATCH ath-next 7/7] wifi: ath12k: keep the vdev up when the width changes during a CSA
Date: Wed, 23 Dec 2026 13:21:15 +0100
Message-ID: <e1c748643c8dc0b10cebeb3b1910e955ba588be7.1798010044.git.julius@bairaktaris.de>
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

ath12k_mac_update_vif_chan() restarts a vdev and leaves it down while a
channel switch is announced, because the beacon for the new channel comes
later. It runs for switch_vif_chanctx(), which ends the countdown, and for
change_chanctx(), which mac80211 also calls when the width of the current
channel context changes, for example for another interface on it.

If that happens during the countdown the vdev is restarted on the old
channel and stays down. The firmware counts down in the beacons, so the
countdown stops and the new beacon that would bring the vdev up again never
comes. The AP is silent until it is started again.

Leave the vdev down only when mac80211 switches the context, or when the
vdev is down for that reason already.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 8fb5f740271b6..bed0a3df00ce7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11883,7 +11883,7 @@ static int ath12k_mac_update_peer_puncturing_width(struct ath12k *ar,
 static void
 ath12k_mac_update_vif_chan(struct ath12k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
-			   int n_vifs)
+			   int n_vifs, bool ctx_switch)
 {
 	struct ath12k_incumbent_signal_interference *incumbent;
 	struct ath12k_wmi_vdev_up_params params = {};
@@ -11968,10 +11968,12 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 		 * beacon templates. The beacon content is updated only
 		 * after CSA finalize, so we mark CSA in progress and skip
 		 * VDEV_UP for now. It will be handled later in
-		 * bss_info_changed().
+		 * bss_info_changed(). A change of the current context does
+		 * not end the CSA.
 		 */
-		if (link_conf->csa_active &&
-		    arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP) {
+		if (arvif->is_csa_in_progress ||
+		    (ctx_switch && link_conf->csa_active &&
+		     arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP)) {
 			arvif->is_csa_in_progress = true;
 			continue;
 		}
@@ -12066,7 +12068,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
 						   ath12k_mac_change_chanctx_fill_iter,
 						   &arg);
 
-	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs);
+	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs, false);
 
 	kfree(arg.vifs);
 }
@@ -12868,7 +12870,7 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
 
-		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+		ath12k_mac_update_vif_chan(group_ar, group_vifs, count, true);
 
 		/* A hit on the old channel is reported before the answer to
 		 * the restart, so none can follow.
-- 
2.53.0

