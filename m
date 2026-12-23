Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028479;
	b=eKB6SluBF+pxlHLlyclPmqWdDkM4nUCHADAftoal33YzPc47TcwZ0PdFixOhZzpaGzzt
	 G3xrBZdHX0TJlWoIcUm+8fYFH6zOWjX2EWdXEOM4tZxzMN/EoHW4ztcOqRAeUkQx2onFV
	 8khAEj/wN37rckrO70+oOmIixFgxEOw6Trub+oVLNYqUlwU3aIun8chrGGx3Y6OyL11/v
	 JwPd05/affPwhAwbO9MDHruBLxs7Lg2nQY6MDrsbl+t7lmyZS0UN4xk6CuffFFpn7ohND
	 GAE3tN3onn4ZZwISbxt1hkvzHveK9kX0tI2zDjDg4ButkoHRhpoYWPTsU8F6aPyyU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
	b=Yc6L01yyLhr+PoRwND76ovlGoTR/7tFJe2VkUmQlIk3dFI0enLGJk1Z4c9PVZKojkA1w
	 NWkCoq9yPsX1qehBM6QUSCp+Y/f9saiNy2QE9yZFs08LExvJl0PmL0gnCOp3Qe718+8DM
	 FcIpdcj/69ws4rCOb1sRk29cwdBHWy4h0ayKa08KMCn5qsqzAZ0IuciqWkBrdjPyZ7NuA
	 ivjGmxG9gGIv+qOLa9/f6S8DnzeOu6xE3VZV6VmWFaoh8P6hY+w1FrvHQyVJGzS0yYX8t
	 Hw3TTt1bi5VNipbCZCDJRa9XuFcKYCPLXezXnvyO7wd75aG2jwm5/PV4JVSVn0WTH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ej+1IXo3;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B05606A337
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B05606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ej+1IXo3
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56c646b924so273627566b.3
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 04:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028478; x=1798633278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=Ej+1IXo3p4v2ou8uV5Ft4GeiagYUodpnY8AHOlgJ9LlZtTSHBzRfVen4B/f79uS229
         QQyuwDntWK9u7/6Mh3S3CmgCg3uOzXLP7q+3nZdgNwBt21h23aS3lSOh8IaoBLLOoR/s
         rJ8W5HR9Mww1+NNfxXfGX9JbJrJxc412WKwRx3Nhk7wc+Ae4Iv+N+cfMNmpPjJ/0Hb7G
         amEikPuyB0DAarn4vErRVAgfcRi24Vpv5l09ZcBS0oLHR/CfjWpkpOuYvgQ+m4f26GQD
         wQRxf72phLPBvMn9kC+2NdTHpMF7PLisxASVWgIss8J8sZVynWttx6D6aWWINTPwpgbg
         uhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028478; x=1798633278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=TeoAHShC3eU3OAiSv/u6ZL7cB1wxpm0Bhy9uq7cQCPeo55HYyXf+4rjMFVDecQwnqH
         Bthb1VWwmk2/P3pTaqQASmP1QkSy0NcJH52WxI13+NHhPTkB5yzGji2+L5pZI7HfDPPm
         pmXIJ5NOAVcBb7jHS44xAW2WZv6jvrO/UHOUuRaHXT5kuXX6yKMh74rAgbMCy/u2OPcS
         bxmXUMSgsRQ665D31buHs1sbk6qpgMZFA9+NG+akXgQnGh1aREbHsUEctYVfDDy2b4EN
         iawrcRtNRpwtuidTwV+eC6cva4qCwOFaiDXE+0qfKeajw3AhjY4NKjiX/8QQa2GGTV9H
         PqsA==
X-Forwarded-Encrypted: i=1; AL+hErF37QXJ45CFkSbpwYknZLKJdfSAGK3KEJ69/JHKotUD+Bui2VuMDnDmjQZRcRE2rxiSGgHhuRPVCGblWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkSiqju0qv5wX9Atk3Sw30cexX2kbUcTk8/40+rVHlfNyCte3o
	BkDfGr9N5o/21pg1nzjtw/W5yis87hBZKSizOk64fmEivn1Jg3GxvE1zchZaKSB9kw==
X-Gm-Gg: AZFdTZcf9HBAGPx6kPeJWyum+Oowu7cD35J/52wV0/nv7xV/4Pps+JNrJRv4GAzTZPm
	nM2cCI+3FrsGzFGBBdxcoLpho8pEvjB+DqzfvB2Iw64quzIX+/arndPPaV4jsgl/NdZf6sqinpG
	Z5qJFbGvYKra7WnRvdeDFSErk7LVAY2h0E+MyHcNmu35mCzGxJJrLwA4ks/0lGy+ae4xFanlxLn
	Emy01gxuSqf1L6sddUJh9uUva4FUIN9obllBkAAAAPVnS4eOmOu/6yhUa5gF11urH56/UGCyKoo
	yz37BM73pSdM3rk9P5MY+zEmSNmy5aebkvcVU5xSIlfFrzyiVX/Xt70wg3NfGpXukmD6vSKW+T6
	AFOfF+Y4jkW5LdnB3mbCGkg4mRRFfUw0Qi0SMGqc5LBRoV+ZF4/gcDsKDd0KA8YiEud/pPIfyha
	AUucvABDU61VVoh4mgpO9abhfgEYszPafoZcp4XydOH5X3CZaj2TPTPR+ed+iv30QIFR32lHrLX
	NUuyjwaS5ZrJFgfP7fmoC2CCPKVdn/PAOV+R63rF0Fq4tYXLbyhRM4dLnEkht9gehJvEcd6fTFV
	gpSE3nweo+8sNuT6Mpu4v741Jo/mzebWNrgDz4xBui5r81PANc+HMbJcrZQb256AOLwMIA+CfE0
	r/SesNIRKSJTBeM8v4oyoYJgTObQtbhZG6fk/5ig/16d1/My7QhDE/EZaOaKycTPd/M+KDr5Oys
	nnik1b0Nz5JAU6vL/gmDQrBBgRJP4wwbO9iAARd4Mh1BhsVyoJ/fuaQOq9k3cQtrJXoWD2qXoyC
	oUYMGOCt6E98TRhBec1M6WSeY0I+vNlDzA34aEbZwrXPQaJlrEsFyLSC5TR0+mcmz4KhnwqikME
	FrSQ96N8g87zujQoNJ+FpfFFcfiLLQwdUsIJte2UD0xbXXPo5sKpKIc=
X-Received: by 2002:a17:907:2d22:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c59ea80202emr378338266b.13.1798028477788;
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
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
Subject: [PATCH ath-next 1/7] wifi: ath11k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:09 +0100
Message-ID: <42276d3aae2720433916c90b4ac5980cee67d737.1798010044.git.julius@bairaktaris.de>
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

The firmware can report radar while mac80211 switches the channel context
of an AP: on the old channel until the vdev is restarted, on the new one
from then on. ath11k passes the hit to ieee80211_radar_detected() without
a context, which marks every context the driver knows, except those that
replace another one. During the switch only the old context is marked. It
is freed before the work that handles the mark gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context as
before.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h | 13 ++++
 drivers/net/wireless/ath/ath11k/mac.c  | 85 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h  |  1 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  2 +-
 4 files changed, 100 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..52326c9db6aac 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -790,6 +790,19 @@ struct ath11k {
 	struct ath11k_spectral spectral;
 #endif
 	bool dfs_block_radar_events;
+
+	/* Radar hits wait here for the wiphy mutex, so that a channel switch
+	 * in progress is over when they are reported.
+	 */
+	struct wiphy_work radar_work;
+	/* protected by data_lock, 0 when the channel is not known */
+	u32 radar_freq;
+	bool radar_pending;
+	/* The channel that a switch left while a radar hit was waiting,
+	 * protected by the wiphy mutex.
+	 */
+	struct cfg80211_chan_def prev_chandef;
+
 	struct ath11k_thermal thermal;
 	u32 vdev_id_11d_scan;
 	struct completion completed_11d_scan;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..524dcbbddd7a9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6807,6 +6807,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(hw->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 }
 
@@ -7783,6 +7786,76 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
+static bool ath11k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (!def->chan)
+		return false;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath11k_mac_radar_arg {
+	u32 freq;
+	struct ieee80211_chanctx_conf *ctx;
+};
+
+static void ath11k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath11k_mac_radar_arg *arg = data;
+
+	if (ath11k_mac_chandef_has_freq(&ctx->def, arg->freq))
+		arg->ctx = ctx;
+}
+
+static void ath11k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, radar_work);
+	struct ath11k_mac_radar_arg arg = {};
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	ieee80211_iter_chan_contexts_mtx(ar->hw, ath11k_mac_radar_iter, &arg);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (!arg.ctx && prev.chan &&
+	    (!arg.freq || ath11k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	ieee80211_radar_detected(ar->hw, arg.ctx);
+}
+
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ar->hw->wiphy, &ar->radar_work);
+}
+
 static void
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
@@ -8568,8 +8641,19 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
+	if (n_vifs)
+		ar->prev_chandef = vifs[0].old_ctx->def;
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
+	/* A hit on the old channel is reported before the answer to the
+	 * restart, so none can follow.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	if (!ar->radar_pending)
+		ar->prev_chandef.chan = NULL;
+	spin_unlock_bh(&ar->data_lock);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
@@ -10828,6 +10912,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 		INIT_WORK(&ar->channel_update_work, ath11k_regd_update_chan_list_work);
 		INIT_LIST_HEAD(&ar->channel_update_queue);
 		INIT_WORK(&ar->regd_update_work, ath11k_regd_update_work);
+		wiphy_work_init(&ar->radar_work, ath11k_mac_radar_work);
 
 		INIT_WORK(&ar->wmi_mgmt_tx_work, ath11k_mgmt_over_wmi_tx_work);
 		skb_queue_head_init(&ar->wmi_mgmt_tx_queue);
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index 127cb476b44b7..85ee431c03921 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -169,6 +169,7 @@ enum nl80211_he_ru_alloc ath11k_mac_phy_he_ru_to_nl80211_he_ru_alloc(u16 ru_phy)
 enum nl80211_he_ru_alloc ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones);
 enum ath11k_supported_bw ath11k_mac_mac80211_bw_to_ath11k_bw(enum rate_info_bw bw);
 enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher);
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq);
 void ath11k_mac_handle_beacon(struct ath11k *ar, struct sk_buff *skb);
 void ath11k_mac_handle_beacon_miss(struct ath11k *ar, u32 vdev_id);
 void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..d21d75d034249 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8492,7 +8492,7 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	if (ar->dfs_block_radar_events)
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		ath11k_mac_radar_detected(ar, ev->chan_freq);
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0

