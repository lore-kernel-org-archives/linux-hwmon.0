Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028485;
	b=VH8tJ1baBzsCdSAeHg/ugjTzwWKIqwsz0F/GJ0es8sa5P8H7odfLkuq/NcKBIHA6Tolv
	 hoi/xZjXZpQO9p4EHNL2QzDv0CU6optOz51sbRe1vRa6Wt8qclsKctiS5vBNt1dgi6UhE
	 ZBW8TqAS3klKC2p2RbAhuD0RHunnq9Wm+Y4xPx0c8/ss/nN5uMTtmpuNYser50U9S5Dvb
	 I+Laq0qhNOat7jup7jOj05nOgFTBzj72N9pJxy1U3XUC7syr9i5aa9nEgl3DGS/Z8vFOP
	 rP9bhpsMPuVbXIGdNcRydOTn1i6oj8xrTkP/1QPEUWJCfJ4T1oYCnbtKSNPAXgOViyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
	b=nZBbIBMXLyoZNjLJ9gOYAvYxOfI3oi7zbJ4IeK7gVv1M7S3ty9UkGA13NDk82Lt8B0MK
	 0QWw7kJhQq9BGKIos0eY95Zj3nk0td5+N3/iFltOQL37XlK8mf3kE+MMv++f54f66Vyp9
	 AsDKiPB8JlEb1hOmDtr1OPpnvJCljNzx7UCtJzvf1E4c4S5NYXssW//tlLCmBjEL2IsnK
	 QTwbSWvrNiYNK549GRPDx/l/j8Ku+btnEiGPcsBtl9FYTaUqU5+8A4TARZyTQZVexhHlr
	 ivy7V4uVDarGRN0Sy8lKRgTWMHLue74Kc9r4ErhJTxflHY7lQ5lDyhADFC1VosZBg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXEg1+RK;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951FC606A695
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951FC606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXEg1+RK
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59b602888cso283329566b.2
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028484; x=1798633284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=qXEg1+RKC5mUty3TmSa5z9CDqGB2BLHPhAG4ofWQUySPH26uL7IBcVjPoM59pzOPj6
         ybq6cruxrQulnahVi7bfVlpVs3ZeAM66lkGgPpZfOJsDs5zLyRhXuWcQ4QB5JnWsLx0h
         CeRjvBaXg+TC5GQVMiMq32KSnm+4O+tZUjjYMGOZOs/JyzafOVLLk2Mt9nT6Cxs1wDtY
         jPwNNgeN9Pqb5Lu/INudS/mNcs3a2iWe8ceygi91my26mL8BdYHvxTgwUGsKF5pYtmPb
         NsjjUiIYwf+FZ87i49/uKo55CwJdTYKvS/gPzt5c8/oFpWVHH3xS1VlkjGqo5mselznR
         N0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028484; x=1798633284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=MyLdgAXTb5UXoI+FCm7bNhIo85M0pA7zrQT2QI5bfETZD4qxkhnBvCm6mMpLB4XloO
         IvrOOO8pU4UU7yDNLCEUqKjxBtZsbSk7lLKQOdpJ3JCeBve2HNj+89NoU6NXWXLdNZXf
         9GofC8157Sq6azu3dH857AY4Kk5GIgOuzOZy2auVLyADxhrhXDUlxEXFjCu/VEj+Ek26
         iyXb6qrhzi78WLzwaXvj7syiY5dvqyRU5K2lAqW1s3e0r8BGpHNym+83jCmVBDxnWQqQ
         PJy4ZJBVZobg6gs+m+AggRj1ix8+4iIqCAibOM7KbDZirRRcgwdQsuV9Xhk7BQjgNIFX
         QJXg==
X-Forwarded-Encrypted: i=1; AL+hErFeNgJUWZMK+SPdWB5k2fDquWqL1IYEEhMSPsOCgZLD01RJ0L3Okt/UKjm7oX/KkfgZRIJ4H8QpxPJCJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRzJTiqiqVpc38YNRn74QIdHzdWXVgIReMUnbG/oTpyjPQ4W3C
	OaFs1nBfgBmQp5qkUTKuo22jCVOvKZIyUuVe0bTmwlEgyW215hvip0+k/RdGHRNSZA==
X-Gm-Gg: AZFdTZcjflXmLOd5fIlT7GFcqbls7Rmlzb2DI2Pxx1J1oruT2wvF6CsxUkUpSAbK4Ih
	SZq0E2dMcA8sxGKjubqobspkuM1xsfA51XSYCHvNxqusn7x+XLANuSNwkBkd51FEqB7gV8EWrlI
	TnNmMNPM+ctVSo3rvTIw8r8mZF3jz8XuzwckIVsAMapdpIhuh7qkxxrBTRwHPCRsy8aENbVBYNk
	/WKEWDgnoToZ3M+encczVlFBHW9MAWkUSdOJQ1hOEFstfJrkjQPi3ZRp2QNn42LKmScnEgRe2p6
	9ervbVxVXaK2ovOwVd/jtozNs45EpuBXUPagyornHDugwHX3JLOlvYk/2BkU3+ZS/4b9ohfHNPb
	FNkeIjKFwdxHManvX9JsMdkKh1E7X3wTzvpccnzsRRty1iSLoCMsrDX+8YaXcqeABkK532EbJUz
	7HGEyxztb0+72I9k8WP+g69KJ/RUGN0RHYmbo0et8DiaFe1BC66VApp3wUK2fWsmYnGiY3EveQS
	xuINoJtmmFHMwFkDCk7vJqpIEeEjs9wSX8M98B3cbmNHDHiWpqpQ2A2H8+Z6kavkmH0Jmny212v
	UpTNcZ4aCyqRN/s7Et5fiWf+mD/zTF7JvuuJxjTEJ740DvlpE4K1hvWUoykOCqhkAisOdrNzT7C
	dUO8ZFn99G67+MN6xAzbACBEFp149TqZVjhjfGGXS9Li+MXjoATGxTeCSkOWsG3zZ6Qdpm0Ciky
	flaRJ8ziTWOw8znj6CD1uIi8tv135b3IKOwjlCR0pFNonGQrBwW+SYgvmoAcOSlfPTRmjLIAD9p
	Azq3/ZRugNamTB2fl0Pwk1zFFtdZNKBtzcvfiqrIG+DDqX9dNQbD5eBPo3SysONcdXOWPZwotRF
	p7KBLloubvguuL5RNsohb7geZ2NGBKdhCg==
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id a640c23a62f3a-c59ea80eeb1mr379055266b.27.1798028483825;
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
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
Subject: [PATCH ath-next 5/7] wifi: ath11k: do not send the old beacon on the new channel after a CSA
Date: Wed, 23 Dec 2026 13:21:13 +0100
Message-ID: <f26408fb792186a41796787055489ed87ef95106.1798010044.git.julius@bairaktaris.de>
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

When the countdown of a channel switch ends, mac80211 calls
switch_vif_chanctx() and sets the beacon for the new channel afterwards,
in a work of its own for each AP. ath11k restarts the vdev in the callback,
installs the beacon again and brings the vdev up. That beacon is still the
one of the countdown. It names the old channel and announces a switch with
the full count.

The vdev sends it on the new channel until the work has run. The work waits
for the wiphy mutex, which is held until the vdevs of all APs of the radio
are restarted, one after the other.

Leave the vdev of an AP down after the restart and bring it up when
mac80211 has set the new beacon. A non-transmitting BSS is announced in the
beacon of its transmitting BSS, so bring it up after that one. ath12k waits
for the new beacon in the same way since
commit 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize
to avoid stale beacon").

mac80211 can also change the width of the channel context during the
countdown, with change_chanctx(). The countdown goes on after that, so keep
bringing the vdev up at once there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  2 +
 drivers/net/wireless/ath/ath11k/mac.c  | 76 ++++++++++++++++++++++----
 2 files changed, 66 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 52326c9db6aac..9a808716db508 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,6 +395,8 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	/* restarted for a channel switch, waits for the new beacon */
+	bool csa_up_pending;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 524dcbbddd7a9..cd37d07a98cf9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1707,6 +1707,48 @@ void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif)
 	ath11k_mac_setup_bcn_tmpl(arvif);
 }
 
+static void ath11k_mac_vdev_up_after_switch(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k *ar = arvif->ar;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	arvif->csa_up_pending = false;
+
+	ret = ath11k_wmi_vdev_up(ar, arvif->vdev_id, arvif->aid, arvif->bssid,
+				 tx_arvif ? tx_arvif->bssid : NULL,
+				 arvif->vif->bss_conf.bssid_index,
+				 1 << arvif->vif->bss_conf.bssid_indicator);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to bring vdev up %d: %d\n",
+			    arvif->vdev_id, ret);
+}
+
+/* mac80211 has set the beacon for the channel that the AP switched to */
+static void ath11k_mac_csa_beacon_set(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k_vif *iter;
+
+	if (!arvif->csa_up_pending)
+		return;
+
+	/* The beacon of a non-transmitting BSS is part of the beacon of its
+	 * transmitting BSS, which has to be up first.
+	 */
+	if (tx_arvif && tx_arvif != arvif && tx_arvif->csa_up_pending)
+		return;
+
+	ath11k_mac_vdev_up_after_switch(arvif);
+
+	list_for_each_entry(iter, &arvif->ar->arvifs, list)
+		if (iter->csa_up_pending &&
+		    ath11k_mac_get_tx_arvif(iter) == arvif)
+			ath11k_mac_vdev_up_after_switch(iter);
+}
+
 static void ath11k_control_beaconing(struct ath11k_vif *arvif,
 				     struct ieee80211_bss_conf *info)
 {
@@ -3584,6 +3626,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					    ret);
 		}
 
+		ath11k_mac_csa_beacon_set(arvif);
+
 		if (arvif->bcca_zero_sent)
 			arvif->do_not_send_tmpl = true;
 		else
@@ -7738,6 +7782,8 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 static int ath11k_mac_vdev_start(struct ath11k_vif *arvif,
 				 struct ieee80211_chanctx_conf *ctx)
 {
+	arvif->csa_up_pending = false;
+
 	return ath11k_mac_vdev_start_restart(arvif, ctx, false);
 }
 
@@ -7862,7 +7908,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
-	struct ath11k_vif *arvif, *tx_arvif;
+	struct ath11k_vif *arvif;
 	int ret;
 	int i;
 	bool monitor_vif = false;
@@ -7893,6 +7939,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				arvif->csa_up_pending = false;
 				continue;
 			}
 		} else {
@@ -7911,22 +7958,15 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			continue;
 		}
 
+		if (arvif->csa_up_pending)
+			continue;
+
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
 		if (ret)
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
 
-		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
-		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
-					 arvif->bssid,
-					 tx_arvif ? tx_arvif->bssid : NULL,
-					 arvif->vif->bss_conf.bssid_index,
-					 1 << arvif->vif->bss_conf.bssid_indicator);
-		if (ret) {
-			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
-				    arvif->vdev_id, ret);
-			continue;
-		}
+		ath11k_mac_vdev_up_after_switch(arvif);
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -8635,6 +8675,8 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_vif *arvif;
+	int i;
 
 	mutex_lock(&ar->conf_mutex);
 
@@ -8644,6 +8686,16 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	if (n_vifs)
 		ar->prev_chandef = vifs[0].old_ctx->def;
 
+	/* The beacon of an AP is the one for the old channel until mac80211
+	 * sets the new one with BSS_CHANGED_BEACON.
+	 */
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (vifs[i].vif->type == NL80211_IFTYPE_AP &&
+		    vifs[i].vif->bss_conf.csa_active && arvif->is_up)
+			arvif->csa_up_pending = true;
+	}
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	/* A hit on the old channel is reported before the answer to the
-- 
2.53.0

