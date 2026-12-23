Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029484;
	b=U2Kk+dMc2Ae3pBpKCTLlJ9VqiwtijG7+qULxYsMMQadq4fj9Iy6BrxswypasApfBkcXY
	 sTIasy8WGwuuF9QBK7fIBEJPJsYsZF2w3texxkBnF72u5g3p0v2jibfcU/a7HT5lg+dq6
	 y9WiVWNgqWIWsilwLaS6zHW7zMfvCYKhuOBsK1c4apbuan+PDxdXlQvJI2BY8gZTvA3NE
	 +cPHmaBHr8ki2OshXtBolWimPTEzmbfQT/NFPrzPN7A6/r0aKH9aIqU/UvKX0scIGRR/6
	 O0qqZuJDG6w1Nbr58R6P02MeZTpS2s3dPl8QIXrlg9wX/VuUStfVHdj/+oTF7mpZINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lB1BSfCn3IESn+pQlz8Kdzl/7+sGrMw7HJx8r9nT+uM=;
	b=2DEtJips+29jxP3yWl4+5p4PFt8CWEKy18R/p96f+vA5zfG9RT8mk/2IXQ0FsDD5sH1Q
	 wWSILS6/y5c0CVlwjuuAyIoKTySNKFJsyEK2oYR0QO/6VLP9CxIMkRjVfGPgf8s4SkibR
	 VTVYDd+I9sIbLPS+gfU5zetAPWIUjBkJ2dXPaGhce8W9M2SGdMxvqDU2D29H8YQMzoWPs
	 uovn060dGMV2Og1EXAHEP+FDq8ToexHn3ByKPXqXckGiFZBoj5tGdTpW5Tio7RAAriJN6
	 LfXPz29fSLBFrwSyrjobpjVGLFKHDUowxW/k68BOK8EHsd1R4pf3ewl8BBYMIz2XLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1rXI6Cv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EBF606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1rXI6Cv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7161F000D9;
	Wed, 23 Dec 2026 12:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029484;
	bh=lB1BSfCn3IESn+pQlz8Kdzl/7+sGrMw7HJx8r9nT+uM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1rXI6Cvsbb2cB2xtsd9KGAXaT10w8B8QLXsNlA3tyqnR014Od3SOlP0TtkdwmND6
	 b15dHVyLk831vJZ/Y7kDjfnoI3b5AWe/mZiBQ2+4KEmGao29fdVo+Nr4OZs2MzXNlB
	 ka/ubhfdZvP5/n+hq8gagSocAAKTpkbpSZRDuhjiSjFmGEqBBxjWfflqOkphd3Ao6R
	 dRUBkxoQDjO7MdqR6lOCjx30REeAAU3KWSU03NkqEgayE+F8fB8V9mnNWgxpnJGcDu
	 Zyp8WA5JzOSpgok9sf5wX+aW7NhaV1EEmw5UyxhVegbTR3fum9IDLbNFDW9JJAvXQC
	 D/QnaI+1sTt8Q==
Message-ID: <sashiko-outbox-286116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 1/7] wifi: ath11k: report radar hits during a
 channel switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <42276d3aae2720433916c90b4ac5980cee67d737.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
 <42276d3aae2720433916c90b4ac5980cee67d737.1798010044.git.julius@bairaktaris.de>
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
Date: Wed, 23 Dec 2026 12:38:04 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] wifi: ath11k: ath11k_mac_radar_work() re-queues work,
  re-opening CSA race
- [Medium] wifi: ath11k: ath11k_mac_radar_work() drops prev_chandef on
  narrower overlap
- [Medium] wifi: ath11k: unmatched radar_freq marks all chanctxs via
  NULL chanctx_conf
- [Medium] wifi: ath11k: switch_vif_chanctx() overwrites pending
  prev_chandef
- [Medium] wifi: ath11k: ath11k_mac_op_stop() leaves stale
  ar->prev_chandef
- [Medium] wifi: ath11k: ath11k_mac_radar_work() ignores
  ar->radar_pending
- [Low] wifi: ath11k: prev_chandef saves non-DFS or still-active old_ctx
- [Low] wifi: ath11k: signed overflow and abs(INT_MIN) UB in
  chandef_has_freq
--

commit cb4ffe40691e9929d312acf277557edd8ff1a5cb
Author: Julius Bairaktaris <julius@bairaktaris.de>

wifi: ath11k: report radar hits during a channel switch

This commit defers ath11k radar event reporting to a wiphy_work item so
radar hits arriving during a channel switch are matched against active
channel contexts or a saved previous chandef after the switch completes.

> diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless=
/ath/ath11k/mac.c
> index 74e552149bcdb..524dcbbddd7a9 100644
> --- a/drivers/net/wireless/ath/ath11k/mac.c
> +++ b/drivers/net/wireless/ath/ath11k/mac.c
> @@ -6807,6 +6807,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw =
*hw, bool suspend)
> =20
>  	synchronize_rcu();
> =20
> +	wiphy_work_cancel(hw->wiphy, &ar->radar_work);
> +	ar->radar_pending =3D false;

[Severity: Medium]
Should ath11k_mac_op_stop() also clear ar->prev_chandef.chan?

If ath11k_mac_radar_detected() sets ar->radar_pending before
ath11k_mac_op_switch_vif_chanctx() checks it, and then queues ar->radar_work
after ieee80211_stop_device() flushes wiphy work, ath11k_mac_op_stop()
cancels ar->radar_work and clears ar->radar_pending while leaving
ar->prev_chandef.chan set.  Because ath11k_mac_op_start() does not reset
ar->prev_chandef, a later radar hit after restart with arg.ctx =3D=3D NULL =
can
consume the stale pre-stop channel and emit a spurious cfg80211_radar_event=
()
for it.

[ ... ]

> @@ -7783,6 +7786,76 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8=
 *mac,
>  	arg->next_vif++;
>  }
> =20
> +static bool ath11k_mac_chandef_has_freq(const struct cfg80211_chan_def *=
def,
> +					u32 freq)
> +{
> +	int half_width =3D cfg80211_chandef_get_width(def) / 2;
> +
> +	if (!def->chan)
> +		return false;
> +
> +	if (def->width =3D=3D NL80211_CHAN_WIDTH_80P80)
> +		half_width =3D 40;
> +
> +	return abs((int)freq - (int)def->center_freq1) < half_width ||
> +	       (def->center_freq2 &&
> +		abs((int)freq - (int)def->center_freq2) < half_width);
> +}

[Severity: Low]
Can the signed casts here overflow or hit abs(INT_MIN) undefined behavior?

freq is an unvalidated u32 from firmware (ev->chan_freq).  If malfunctioning
firmware reports 0x80000000U + def->center_freq1, the subtraction produces
INT_MIN and abs(INT_MIN) invokes signed overflow UB, wrapping back to a
negative value that is less than half_width and falsely matching the channe=
l.
Using abs_diff(freq, def->center_freq1) < half_width avoids both overflows.

[ ... ]

> +static void ath11k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work=
 *work)
> +{
> +	struct ath11k *ar =3D container_of(work, struct ath11k, radar_work);
> +	struct ath11k_mac_radar_arg arg =3D {};
> +	struct cfg80211_chan_def prev;
> +
> +	spin_lock_bh(&ar->data_lock);
> +	arg.freq =3D ar->radar_freq;
> +	ar->radar_pending =3D false;
> +	spin_unlock_bh(&ar->data_lock);

[Severity: Medium]
Can ath11k_mac_radar_work() re-process a stale ar->radar_freq when re-queue=
d?

cfg80211_wiphy_work() removes ar->radar_work from rdev->wiphy_work_list
before invoking ath11k_mac_radar_work().  A second WMI radar event on anoth=
er
CPU can update ar->radar_freq and re-queue ar->radar_work before the first
run acquires ar->data_lock:

kworker                           <softirq>
cfg80211_wiphy_work()
  list_del_init(&radar_work.entry)
  ath11k_mac_radar_work()
                                  ath11k_mac_radar_detected()
                                    spin_lock_bh(&ar->data_lock)
                                    ar->radar_freq =3D freq2
                                    ar->radar_pending =3D true
                                    spin_unlock_bh(&ar->data_lock)
                                    wiphy_work_queue(&ar->radar_work)
    spin_lock_bh(&ar->data_lock)
    arg.freq =3D ar->radar_freq
    ar->radar_pending =3D false
    spin_unlock_bh(&ar->data_lock)
    ...
cfg80211_wiphy_work()
  ath11k_mac_radar_work()
    arg.freq =3D ar->radar_freq     <-- re-reads stale freq2

If the AP switches channels before the second run, the stale frequency
matches neither active contexts nor prev_chandef, causing
ieee80211_radar_detected(ar->hw, NULL) to falsely report radar on the new
channel.  Checking ar->radar_pending under ar->data_lock and returning early
when it is false would avoid this.

> +	ieee80211_iter_chan_contexts_mtx(ar->hw, ath11k_mac_radar_iter, &arg);
> +
> +	prev =3D ar->prev_chandef;
> +	ar->prev_chandef.chan =3D NULL;
> +
> +	if (!arg.ctx && prev.chan &&
> +	    (!arg.freq || ath11k_mac_chandef_has_freq(&prev, arg.freq))) {
> +		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
> +		if (arg.freq)
> +			return;
> +	}

[Severity: Medium]
Does gating prev reporting on !arg.ctx drop departed DFS subchannels during=
 a
bandwidth-narrowing switch?

When an AP switches to a narrower overlapping channel (such as 80 MHz
channels 52-64 to 40 MHz channels 52-56, or 160 MHz channels 36-64 to
non-DFS 80 MHz channels 36-48), a radar hit on the old wider channel whose
ev->chan_freq falls in the overlapping span matches new_ctx and sets arg.ct=
x.
prev is then discarded, leaving the vacated DFS subchannels available inste=
ad
of enforcing the 30-minute non-occupancy period (and in the 160-to-80 MHz
case, reporting a spurious radar event on non-DFS channels 36-48).

> +	ieee80211_radar_detected(ar->hw, arg.ctx);
> +}

[Severity: Medium]
Should an unmatched non-zero arg.freq fall through to
ieee80211_radar_detected(ar->hw, NULL)?

When arg.freq is non-zero and matches neither an active channel context nor
prev (for example after bandwidth narrowing via ath11k_mac_op_change_chanct=
x(),
which does not save ar->prev_chandef), control falls through with
arg.ctx =3D=3D NULL.  ieee80211_radar_mark_chan_ctx_iterator() treats a NULL
chanctx_conf as a wildcard and marks every active channel context on the
radio, falsely marking unrelated clean channels unavailable for 30 minutes.

[Severity: Medium]
Does calling ieee80211_radar_detected() here re-open the CSA race by
re-queuing work behind a pending channel switch?

ieee80211_radar_detected() only marks ctx->radar_detected and appends
local->radar_detected_work to the tail of rdev->wiphy_work_list, while
cfg80211_wiphy_work() releases wiphy->mtx after each work item.  When a WMI
radar event is followed closely by CSA completion
(ath11k_wmi_process_csa_switch_count_event() -> ieee80211_csa_finish()),
wiphy_work_list holds [ar->radar_work, csa.finalize_work]:

kworker (wiphy_work)
ath11k_mac_radar_work()
  ar->radar_pending =3D false
  ieee80211_radar_detected(ar->hw, old_ctx)
    old_ctx->radar_detected =3D true
    wiphy_work_queue(&local->radar_detected_work)  <-- behind CSA

ieee80211_csa_finalize_work()
  ieee80211_vif_use_reserved_switch()
    ath11k_mac_op_switch_vif_chanctx()
      !ar->radar_pending -> ar->prev_chandef.chan =3D NULL
    list_del_rcu(&old_ctx->list); kfree_rcu(old_ctx)  <-- mark lost

ieee80211_dfs_radar_detected_work()
  old_ctx is gone, new_ctx->radar_detected =3D=3D false  <-- radar dropped

The radar hit on the old channel is silently lost and the 30-minute
non-occupancy period is never enforced.  Before this patch,
local->radar_detected_work itself was queued ahead of csa.finalize_work and
ran first, so this is a regression for that ordering.

[ ... ]

> @@ -8568,8 +8641,19 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_=
hw *hw,
>  	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
>  		   "chanctx switch n_vifs %d mode %d\n",
>  		   n_vifs, mode);
> +	if (n_vifs)
> +		ar->prev_chandef =3D vifs[0].old_ctx->def;

[Severity: Medium]
Can a second ath11k_mac_op_switch_vif_chanctx() overwrite a pending
ar->prev_chandef before ath11k_mac_radar_work() runs?

cfg80211_wiphy_work() drops wiphy->mtx between work items, and
ieee80211_vif_use_reserved_switch() can also call drv_switch_vif_chanctx()
twice in one critical section (once for SWAP_CONTEXTS and again for
REASSIGN_VIF).  If a second switch runs while ar->radar_pending is still tr=
ue
from channel A, ar->prev_chandef is overwritten with channel B, so channel A
is never passed to cfg80211_radar_event() and ath11k_mac_radar_work() falls
through to ieee80211_radar_detected(ar->hw, NULL), falsely marking the new
active channel.

[Severity: Low]
Should ar->prev_chandef only be saved when old_ctx->radar_enabled is set and
old_ctx is actually being replaced?

When switching from a non-DFS channel to a DFS channel and a radar hit
arrives during the switch with radar_freq =3D=3D 0 (unknown or coalesced fr=
om two
frequencies), ath11k_mac_radar_work() calls cfg80211_radar_event() on the
non-DFS prev_chandef and broadcasts a spurious NL80211_RADAR_DETECTED event
to userspace.  Under CHANCTX_SWMODE_REASSIGN_VIF, if another vif still
references old_ctx, it also stays in chanctx_list and gets reported twice
when radar_freq =3D=3D 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798010044.gi=
t.julius@bairaktaris.de?part=3D1
