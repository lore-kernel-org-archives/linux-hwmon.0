Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029522;
	b=xpCzb4aC5MyRUWbnaq4oP6BIID8lqfYgIcNwU9cBlqN6evJpOgN0GZf2ldIAYmuOYtyo
	 diGzqJdwhYkAhEK+KmYxFBz132P2iwuYK+zrGtAcGvniExqI2YcU+pzpqH2wJD3RAw8G2
	 lJVh3ztUYqpPfObyp0bryU1qUt0r9jEAKXhzN7+sygjm9h6IiKrDVJUF+kTkl8bGo58A2
	 1W4xrmZ4RhMsUuoUskNNiDmCNJeHlJI5aDpPwk7As1J7m/8N1RNW2bU+7cbD0hDkKjD/m
	 ZyqH3tDcbgI052sOKPMvnvGoDQ0aRqj24Bt3fEGwClPQmQrs258wJ88gHUOBLyMiFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p7ffzU5OpEMznHP/XyyjwFzbcoc3VQxKFU0sW2oy040=;
	b=X8b0aBEomNws0tNT4HBCligXKGlFeZYOoMT9UidYgjproxotfvVqZTPHeWHTPDNY+0za
	 7Nt3L92vexNKh9Ln8jiW0h7R+i7UmLZkfqyvcdyRzF/OELC/xxD2v8NRmnEWGSzXLNt7M
	 VPwcm6yZTnLnloaQcto9t4cYHp7Lub//jx6j5CJwAwreBh0J7/DGUtRRJ9DblTdtXPm34
	 Ze2GoDZCa+QmHRJKz76BYRQ7u/A1y9Ll8LHk19usbVZSA9q/twZYoHi3To19CvQ0GhHEn
	 tWJOY/QBBc1hR3+qcWxDy8if5E+il6fU3O1v4dB40hm59jTMtIUAEH4d49wXOGAKXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKsLRCRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF0D606A33B
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKsLRCRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BCA81F000DA;
	Wed, 23 Dec 2026 12:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029522;
	bh=p7ffzU5OpEMznHP/XyyjwFzbcoc3VQxKFU0sW2oy040=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKsLRCRZ+sPEbh2+oO/RnIcI0XltSNVTWPl7x0WFcwajb1QR6yZebNXtQS++H9ANw
	 Zs/8Rp/WMQJ0cMWUZd9bkbikcU0pKAGdVotLZ5fe2cOZiy5sXj8Ht07cisS/oYQ9RS
	 l+DBlO/iB1p5JXAW8kpBT2LHi5JBeQaWPJfSqnrYYyXwgSPnm5HmXZwWr5/OivwM2g
	 +xhENX/Gm2t0+90vOTQhsYKRTgCPSNlbkaCt1hkIeiY96IDiYIJF0X32+7yy4qmFfc
	 jmUW5aWqQ5TDcnFbbibDDYjoZ0KyZklZ/9XTgSiXijL7ETk8nqBYCDQR0Tzd4LWLSE
	 FJtR6HKYCAWgA==
Message-ID: <sashiko-outbox-286118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 7/7] wifi: ath12k: keep the vdev up when the
 width changes during a CSA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <e1c748643c8dc0b10cebeb3b1910e955ba588be7.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
 <e1c748643c8dc0b10cebeb3b1910e955ba588be7.1798010044.git.julius@bairaktaris.de>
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
Date: Wed, 23 Dec 2026 12:38:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] wifi: ath12k: data race on CSA countdown counters during
  change_chanctx()
--

commit 9e56b11b8381d3bfe03bff177b2ad0786a6be4f2
Author: Julius Bairaktaris <julius@bairaktaris.de>

wifi: ath12k: keep the vdev up when the width changes during a CSA

This commit adds a ctx_switch parameter to ath12k_mac_update_vif_chan() so
that AP vdevs are only left down during a CSA when switching channel
contexts, keeping them up when change_chanctx() updates the current
context.

> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless=
/ath/ath12k/mac.c
> index 8fb5f740271b6..bed0a3df00ce7 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c

[ ... ]

> @@ -11968,10 +11968,12 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
>  		 * beacon templates. The beacon content is updated only
>  		 * after CSA finalize, so we mark CSA in progress and skip
>  		 * VDEV_UP for now. It will be handled later in
> -		 * bss_info_changed().
> +		 * bss_info_changed(). A change of the current context does
> +		 * not end the CSA.
>  		 */
> -		if (link_conf->csa_active &&
> -		    arvif->ahvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP) {
> +		if (arvif->is_csa_in_progress ||
> +		    (ctx_switch && link_conf->csa_active &&
> +		     arvif->ahvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP)) {
>  			arvif->is_csa_in_progress =3D true;
>  			continue;
>  		}

[Severity: Medium]
Can falling through to ath12k_mac_setup_bcn_tmpl() during a CSA countdown
introduce a data race with ath12k_wmi_process_csa_switch_count_event() on
arvif->current_cntdown_counter and mac80211's cntdwn_current_counter?

ath12k_mac_op_change_chanctx() runs in process context holding only
wiphy_lock with softirqs enabled, while
ath12k_wmi_process_csa_switch_count_event() runs in softirq context holding
only rcu_read_lock(). Neither side holds ar->data_lock, so the two paths can
interleave when a channel width change happens mid-CSA:

CPU0                            CPU1 (softirq)
ath12k_mac_op_change_chanctx()
  ...
  ath12k_mac_setup_bcn_tmpl()
    ieee80211_beacon_get_template()
      /* snapshots count N */
                                ath12k_wmi_process_csa_switch_count_event()
                                  ieee80211_beacon_update_cntdwn()
                                    /* decrements counter to N - 1 */
                                  arvif->current_cntdown_counter =3D N - 1
    ath12k_wmi_bcn_tmpl()
      arvif->current_cntdown_counter =3D N  <-- stale overwrite

CPU0 then installs a beacon template with the stale count N and overwrites
arvif->current_cntdown_counter, causing the next firmware event for count N
to decrement beacon->cntdwn_current_counter a second time and hit the
countdown-too-fast error when N is 2.

Similarly, if CPU1 processes current_switch_count =3D=3D 0 and queues
csa.finalize_work while CPU0 holds wiphy_lock, conf->csa_active stays true
and CPU0 can reinstall a count-1 template and call ath12k_wmi_vdev_up() on
the old channel before CSA finalizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798010044.gi=
t.julius@bairaktaris.de?part=3D7
