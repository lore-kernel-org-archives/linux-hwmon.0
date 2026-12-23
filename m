Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029793;
	b=AcCRFLzEUHY6JPVgd+gjV2i8nf3q+ljC1nThLhqJyaNuz/rvdSYDVXmgFl4MKt7sHKj9
	 M4l6zJ1To3ttqHj45bxFf1jTeYLsOouc5G0Hj6kLefATbznOqroWB+9mjYbubODUUQ2c5
	 0P27vZZK39BGZVjkYIHyVg7dWt1acJLjnmtNHuWMExhZRaos973tuEFmfhFXO1ddPfdcM
	 sX8wc/X7SkmO/ZWjrgIz6MO8/M3nYPJbV3A8BmDHC0aWz0hJ4/ojy5o/x/OOyPO86c5h2
	 XjP+x2OSn+bsm256JL2tj/AnsAm/bJJgCzHBOaeglqyIg8FjH0EJ0KP89gYZ/GF7t8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rTfMjO04OQ4GvENLgwuMaJdG76gj2gojScy87DlrZxo=;
	b=amhS2LBETE1kViGSeGeer83PdcgNKOiye+DEa45tqUB9P0zTIWJEujBVicPTamjllv9J
	 oTGr2obThJlWGMdO6pm4HgCmpkaVlKUC1u1meicPocywmCZSCN7h9SNCDj8FSly7giueZ
	 N7x6oKfTsB6FQfTM7AspV47WGik2sVinV5joAe6s3x3+x5/nYWMByK5Dt4D07MkQThTkI
	 qDKQ7PDE7p8f+5AyamfNAlm/CjqnMDbXLwKnwxDI6FdVWvVqRfJYGudfY/TSxyiieaywq
	 AjnwJIbgjzZoqPJlMwLcNRIlpBS2nUGyoPxQ6EvWL58GJWjzoVzx9NmRIusj158B3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHLzDr7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B615606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHLzDr7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF7E1F000D9;
	Wed, 23 Dec 2026 12:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029793;
	bh=rTfMjO04OQ4GvENLgwuMaJdG76gj2gojScy87DlrZxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHLzDr7iLFLOWo0MlH54v6YcCiRhkcEtgAMwWEVvoo83uGZiQISPI8vGBYJiVZshx
	 m/9GPPy7rjyt4FL4fkRA7Fca2TXA4XDR4qnOwq3IrIMzgM9kCt7Jg34PG/cHz4lL3p
	 yzhpT/6NdeuXg6yYztfEVBfbmeTtgEyovlX41KVQTO9e9qSYSAqALlriEH4zkxdqqI
	 mvYlFEoSWQcbbEAlan6pNIalvKHeWo5jaGpnCRymjBXaG7Xh4ynlvkkzhY/Z69RKHx
	 lbIorWtlsR3/kg6s7MlVzWlMDT7bIByZe77SgoOQyYfmKFrK2sYyDjTWnME9q29p0b
	 tb1wB+470bTzA==
Message-ID: <sashiko-outbox-286130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 2/7] wifi: ath12k: report radar hits during a
 channel switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <79d2e4d71def8fb8c5f0097230a9138903966cea.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
 <79d2e4d71def8fb8c5f0097230a9138903966cea.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:43:12 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] wifi: ath12k: ath12k_mac_radar_work() mishandles overlapping
  channel switches
- [Medium] wifi: ath12k: missing radar_enabled checks emit spurious
  non-DFS radar events
- [Medium] wifi: ath12k: ath12k_mac_radar_work() falls back to all
  contexts on known freq
- [Medium] wifi: ath12k: ath12k_mac_stop() leaves stale prev_chandef
  across stop/start
- [Medium] wifi: ath12k: ath12k_core_halt() omits radar_work cancel and
  state reset
- [Medium] wifi: ath12k: ath12k_mac_radar_work() lacks radar_pending
  check on re-queue
- [Medium] wifi: ath12k: ath12k_mac_op_switch_vif_chanctx() can
  overwrite prev_chandef
- [Low] wifi: ath12k: ath12k_mac_radar_work() misses arg.reported for
  prev_chandef
- [Low] wifi: ath12k: signed overflow and abs(INT_MIN) in
  ath12k_mac_chandef_has_freq()
--

commit f29767bd048f1e7a740ecc1faa8e27a4500bfd5a
Author: Julius Bairaktaris <julius@bairaktaris.de>

wifi: ath12k: report radar hits during a channel switch

This commit defers DFS radar event reporting in ath12k to a wiphy_work
handler so events arriving during a channel context switch are matched
against active contexts or the vacated channel after the switch finishes.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index 429925b6270d8..b5604fa08355c 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -10248,6 +10248,9 @@ static void ath12k_mac_stop(struct ath12k *ar)
> =20
>  	synchronize_rcu();
> =20
> +	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
> +	ar->radar_pending =3D false;
> +
>  	atomic_set(&ar->num_pending_mgmt_tx, 0);

[Severity: Medium]
Should ath12k_mac_stop() also clear ar->prev_chandef.chan?

If ath12k_mac_op_switch_vif_chanctx() leaves prev_chandef.chan set for a
pending radar hit and ath12k_mac_stop() runs before ar->radar_work, the
stale prev_chandef persists across stop and restart.  A later radar event
with arg.freq =3D=3D 0 (or matching the stale channel) then calls
cfg80211_radar_event() on the pre-stop channel and puts it into a 30-minute
DFS Non-Occupancy Period.

[Severity: Medium]
Does ath12k_core_halt() also need to cancel ar->radar_work and clear
ar->radar_pending and ar->prev_chandef.chan?

During firmware crash recovery, ath12k_core_halt() clears
ab->pdevs_active[ar->pdev_idx] and calls synchronize_rcu() under wiphy
lock, mirroring ath12k_mac_stop(), but leaves a queued ar->radar_work
scheduled.  Once wiphy_unlock() runs, that work can execute while the
hardware is restarting or wedged and report stale pre-crash radar events.

[ ... ]

> @@ -12691,6 +12694,87 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80=
211_hw *hw,
>  }
>  EXPORT_SYMBOL(ath12k_mac_op_unassign_vif_chanctx);
> =20
> +static bool ath12k_mac_chandef_has_freq(const struct cfg80211_chan_def *=
def,
> +					u32 freq)
> +{
> +	int half_width =3D cfg80211_chandef_get_width(def) / 2;
> +
> +	if (def->width =3D=3D NL80211_CHAN_WIDTH_80P80)
> +		half_width =3D 40;
> +
> +	return abs((int)freq - (int)def->center_freq1) < half_width ||
> +	       (def->center_freq2 &&
> +		abs((int)freq - (int)def->center_freq2) < half_width);
> +}

[Severity: Low]
Can casting the raw firmware u32 freq to int overflow here?

ath12k_wmi_pdev_dfs_radar_detected_event() forwards
le32_to_cpu(ev->chan_freq) without range validation.  When freq =3D=3D
0x80000000U + def->center_freq1, the signed subtraction produces INT_MIN
and abs(INT_MIN) remains negative, evaluating as less than half_width and
falsely matching the channel.  Using abs_diff() avoids the signed
conversion and overflow.

> +
> +struct ath12k_mac_radar_arg {
> +	struct ath12k *ar;
> +	/* 0 for each channel of the radio */
> +	u32 freq;
> +	bool reported;
> +};
> +
> +static void ath12k_mac_radar_iter(struct ieee80211_hw *hw,
> +				  struct ieee80211_chanctx_conf *ctx,
> +				  void *data)
> +{
> +	struct ath12k_mac_radar_arg *arg =3D data;
> +
> +	if (ath12k_get_ar_by_ctx(hw, ctx) !=3D arg->ar ||
> +	    (arg->freq && !ath12k_mac_chandef_has_freq(&ctx->def, arg->freq)))
> +		return;
> +
> +	ieee80211_radar_detected(hw, ctx);
> +	arg->reported =3D true;
> +}

[Severity: Medium]
Can ath12k_mac_radar_iter() emit spurious radar events on non-DFS channel
contexts because it does not check ctx->radar_enabled?

When switching between a DFS and a non-DFS channel (or on a single-pdev
radio with concurrent DFS and non-DFS contexts), a radar hit with
arg.freq =3D=3D 0 causes ath12k_mac_radar_iter() to call
ieee80211_radar_detected() on the non-DFS context, and mac80211 forwards
NL80211_RADAR_DETECTED to userspace without checking radar_enabled.  For
the same reason, ath12k_mac_op_switch_vif_chanctx() should only save
old_ctx->def into prev_chandef when old_ctx->radar_enabled is true.

> +
> +static void ath12k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work=
 *work)
> +{
> +	struct ath12k *ar =3D container_of(work, struct ath12k, radar_work);
> +	struct ieee80211_hw *hw =3D ath12k_ar_to_hw(ar);
> +	struct ath12k_mac_radar_arg arg =3D { .ar =3D ar };
> +	struct cfg80211_chan_def prev;
> +
> +	spin_lock_bh(&ar->data_lock);
> +	arg.freq =3D ar->radar_freq;
> +	ar->radar_pending =3D false;
> +	spin_unlock_bh(&ar->data_lock);

[Severity: Medium]
Should ath12k_mac_radar_work() return early if ar->radar_pending is false
under ar->data_lock?

cfg80211_wiphy_work() detaches ar->radar_work via list_del_init() before
invoking ath12k_mac_radar_work(), so a second radar event can re-queue the
work before the first run acquires ar->data_lock:

kworker (cfg80211_wiphy_work)     softirq (ath12k_mac_radar_detected)
list_del_init(&radar_work)
                                  spin_lock_bh(&ar->data_lock)
                                  ar->radar_freq =3D old_freq
                                  ar->radar_pending =3D true
                                  spin_unlock_bh(&ar->data_lock)
                                  wiphy_work_queue(..., &ar->radar_work)
ath12k_mac_radar_work() [run 1]
  consumes old_freq, clears
  radar_pending & prev_chandef
  reports prev_chandef
ath12k_mac_radar_work() [run 2]
  reads stale old_freq            <-- radar_pending is already false
  prev.chan is NULL, falls back
  to arg.freq =3D 0                 <-- reports radar on clean new channel

After a channel switch, the redundant second run fails to match old_freq
and falls through to report radar on the clean destination channel, marking
it unavailable for 30 minutes.

> +
> +	prev =3D ar->prev_chandef;
> +	ar->prev_chandef.chan =3D NULL;
> +
> +	if (arg.freq) {
> +		ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
> +		if (arg.reported)
> +			return;
> +	}
> +
> +	if (prev.chan &&
> +	    (!arg.freq || ath12k_mac_chandef_has_freq(&prev, arg.freq))) {
> +		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
> +		if (arg.freq)
> +			return;
> +	}

[Severity: Medium]
Can these early returns mishandle overlapping channel switches such as a
bandwidth-narrowing CSA?

ath12k_wmi_pdev_dfs_radar_detected_event() passes only ev->chan_freq and
drops ev->chan_width.  During a switch from channel 36 at 160 MHz (covering
DFS channels 52-64) to channel 36 at 80 MHz, a radar hit on the old channel
reporting primary frequency 5180 MHz matches the narrower active context
and returns early without reporting prev, so vacated DFS channels 52-64 are
never marked unavailable.  Conversely, if ev->chan_freq falls only in the
dropped part of prev (such as 5290 MHz when narrowing 52 at 80 MHz to 52 at
40 MHz), the prev branch returns early without calling
ieee80211_radar_detected() on the overlapping active context, bypassing
ieee80211_dfs_cac_cancel().

> +
> +	arg.freq =3D 0;
> +	ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
> +	if (!arg.reported)
> +		ath12k_warn(ar->ab, "failed to find valid chanctx_conf in radar detect=
ed event\n");
> +}

[Severity: Medium]
Should the fallback to arg.freq =3D 0 only run when the incoming arg.freq w=
as
already 0?

If a channel context is removed via ath12k_mac_op_remove_chanctx() (which
does not populate prev_chandef) and a new unrelated channel context is
added before a queued ar->radar_work runs, the known non-zero frequency
matches neither the new context nor prev.  Overwriting arg.freq with 0 then
falsely attributes the radar hit to the unrelated active channel, aborting
CAC or tearing down the AP and placing that clean channel in a 30-minute
Non-Occupancy Period.

[Severity: Low]
Does reporting prev via cfg80211_radar_event() need to set arg.reported =3D
true?

When arg.freq is 0 and prev.chan is valid, execution continues to the
trailing loop; if no active channel context remains on ar, the
!arg.reported check logs a spurious "failed to find valid chanctx_conf"
warning even though prev was just reported.

[ ... ]

> @@ -12774,7 +12858,18 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee8021=
1_hw *hw,
>  		ath12k_dbg(group_ar->ab, ATH12K_DBG_MAC,
>  			   "mac chanctx switch n_vifs %d mode %d\n",
>  			   count, mode);
> +
> +		group_ar->prev_chandef =3D group_vifs[0].old_ctx->def;
> +
>  		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
> +
> +		/* A hit on the old channel is reported before the answer to
> +		 * the restart, so none can follow.
> +		 */
> +		spin_lock_bh(&group_ar->data_lock);
> +		if (!group_ar->radar_pending)
> +			group_ar->prev_chandef.chan =3D NULL;
> +		spin_unlock_bh(&group_ar->data_lock);
>  	}
>  	return 0;
>  }

[Severity: Medium]
Can a second channel switch on the same radio overwrite prev_chandef before
ar->radar_work runs?

Switch 1 releases wiphy->mtx before cfg80211_wiphy_work() runs
ar->radar_work, so a privileged nl80211 channel switch with count <=3D 1
(which finalizes synchronously in __ieee80211_channel_switch()) can enter
ath12k_mac_op_switch_vif_chanctx() first:

nl80211 / CSA                     kworker (cfg80211_wiphy_work)
switch 1 (A -> B):
  prev_chandef =3D A
  radar hit on A sets radar_pending
  unlock wiphy->mtx
switch 2 (B -> C):
  lock wiphy->mtx
  prev_chandef =3D B                <-- overwrites A
  radar_pending still true, keeps B
  unlock wiphy->mtx
                                  lock wiphy->mtx
                                  ath12k_mac_radar_work()
                                    freq_A misses C and prev (B)
                                    falls back to arg.freq =3D 0

Channel A is never marked unavailable via cfg80211_radar_event(), and the
fallback reports radar on the unrelated active channel instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798010044.gi=
t.julius@bairaktaris.de?part=3D2
