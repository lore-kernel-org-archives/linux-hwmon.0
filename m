Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029403;
	b=jqQ1yAOZvqH1PlbfkC5EVTn/xDtIdjbTUpXY7liGEFLelQ9C77dMhs5qv8JoMmYf1jNM
	 hucHDfEZb5Rka1VktCOPFNmkmTDTB09GzWouiSGA11dYNEgYPIXmNM/W+0YH3ngykoqPP
	 YJqHYVTIOPz8VnhAZMpnYf9RFRCLPN6k3WqSxouYrihC/L7GxKx6OwG0werXad4nAWfXd
	 UMaFFgcoIrTId5l3dLFxD44jnXSvPuHWtDg4rF02Kxmdpu8I5BpjDB5op3bAlwMTwqwFZ
	 46Mpgsr9HogbliK3qLyq0xJP0dV4txd91WEa1tTg4MHyYjlPZ0muzM/NiyFKxh53rew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x5ebJfZrGdaXOr8Fc/hAEOLHm8mhB175uyDTaCYyWbA=;
	b=wdIJaNL83gXmpoEiR7w3UU0FMY5StbjzFIFtA/Q5uRVvEgXDscq3wO1EfVulK+DnvGv5
	 0TR6bXijpSe2ar6oneJ6Q8/JLtV/WP6naAoHuSipWjfxuj8VYRJFnNfdomgEin/3YLmP4
	 RbmgxMk7jZlfYoqjQzYbTxlAFM3TAU251JbL4uu+B3Bks7VgP8azvvXtbfGrWouWAdivt
	 vTYJwHnF1xIZBagbYbHqtRSGUTY0rXNy4mpfrWNJ8A8usX59o6kzJDcS5HT5QmYZIBcQK
	 MOzcN9PRoLQ8KjWHRjQGbvTwZ9uM/uj2X5h1OYrn3XNIYWlP2WmWUA1xz4I9fSflSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnLhnZIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D78606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnLhnZIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843B91F000D9;
	Wed, 23 Dec 2026 12:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029402;
	bh=x5ebJfZrGdaXOr8Fc/hAEOLHm8mhB175uyDTaCYyWbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnLhnZIsSRQ6BjifyZiGVNC4ZwyVDcZKb2f8CwtvMEZacwvf5iDLpsPHUkhIQzmqo
	 1bGgGna5Kie378VEpd0EglFXMBgi9h2f4WGbDds4Vp2kp+IVYAwbD3wIOaQy5gejGH
	 oTrbtEJMPDksRFa3Wqrt1xmDFZ9SCr+uJwlaFBGv4rQuK3apbTEDhX1cgxQfzphL6n
	 bVmGBr0y9TjqnjOb6+xhhZvqgysl+TrS++d7/QsumUW8Yi1d7NFGuGdQi0Sh/xI77Y
	 dh+LYh3PzUlO9svKVvf8PjTHjYMcbV5kW017CXWIBdLqkT0cWxEoqyuoSxVO/2fVfi
	 4iX5WaXD3EsXQ==
Message-ID: <sashiko-outbox-286113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 5/7] wifi: ath11k: do not send the old beacon
 on the new channel after a CSA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <f26408fb792186a41796787055489ed87ef95106.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
 <f26408fb792186a41796787055489ed87ef95106.1798010044.git.julius@bairaktaris.de>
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
Date: Wed, 23 Dec 2026 12:36:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] wifi: ath11k: stale is_up breaks change_chanctx() and AP stop
  during CSA
- [Low] wifi: ath11k: bss_info_changed() can bring vdev up without new
  CSA beacon
- [Low] wifi: ath11k: clearing csa_up_pending on restart error breaks
  MBSSID order
--

commit 7a8eeb8db8864d670e4225cbf197a6d618ad7844
Author: Julius Bairaktaris <julius@bairaktaris.de>

wifi: ath11k: do not send the old beacon on the new channel after a CSA

This commit defers bringing an AP vdev up after a channel switch restart
until mac80211 sets the new beacon via BSS_CHANGED_BEACON, and brings
non-transmitting MBSSID vdevs up after their transmitting BSS.

> diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless=
/ath/ath11k/mac.c
> index 524dcbbddd7a9..cd37d07a98cf9 100644
> --- a/drivers/net/wireless/ath/ath11k/mac.c
> +++ b/drivers/net/wireless/ath/ath11k/mac.c

[ ... ]

> @@ -3584,6 +3626,8 @@ static void ath11k_mac_op_bss_info_changed(struct i=
eee80211_hw *hw,
>  					    ret);
>  		}
> =20
> +		ath11k_mac_csa_beacon_set(arvif);
> +
>  		if (arvif->bcca_zero_sent)
>  			arvif->do_not_send_tmpl =3D true;
>  		else

[Severity: Low]
Can ath11k_mac_csa_beacon_set() bring the vdev up here without installing
the new post-CSA beacon template?

Just above this call, ath11k_mac_setup_bcn_tmpl() is skipped when both
arvif->do_not_send_tmpl and arvif->bcca_zero_sent are true.  If a
count <=3D 1 CSA starts after a BSS color change finishes before the next
beacon TX event, the vdev stays down so bcca_zero_sent is never cleared.

When csa.finalize_work then sends BSS_CHANGED_BEACON, the template update
is skipped and the vdev comes up with the stale pre-CSA beacon on the new
channel until a beacon TX completion arrives.

[ ... ]

> @@ -7893,6 +7939,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
>  			if (ret) {
>  				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
>  					    arvif->vdev_id, ret);
> +				arvif->csa_up_pending =3D false;
>  				continue;
>  			}
>  		} else {

[Severity: Low]
Does clearing arvif->csa_up_pending here break MBSSID bring-up order when
the transmitting BSS fails to restart?

ath11k_mac_csa_beacon_set() only defers a non-transmitting sibling while
tx_arvif->csa_up_pending is true.  Clearing it on restart error makes the
failed transmitting BSS look already up, allowing non-transmitting
siblings to send WMI_VDEV_UP without it.

> @@ -7911,22 +7958,15 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
>  			continue;
>  		}
> =20
> +		if (arvif->csa_up_pending)
> +			continue;

[Severity: Medium]
Should arvif->is_up remain true when this skips bringing the vdev up?

After drv_switch_vif_chanctx() returns and before csa.finalize_work runs
BSS_CHANGED_BEACON, mac80211 can synchronously call drv_change_chanctx()
(for example via ieee80211_recalc_radar_chanctx() in
ieee80211_link_use_reserved_reassign()).

That re-enters ath11k_mac_update_vif_chan(), which sees arvif->is_up set
and sends another WMI_VDEV_RESTART to a non-up vdev instead of vdev_stop
and vdev_start.  If firmware rejects it, csa_up_pending is cleared while
is_up stays true, so BSS_CHANGED_BEACON never brings the AP up.

Routing a csa_up_pending vdev through vdev_stop and vdev_start would also
need to preserve csa_up_pending, since ath11k_mac_vdev_start() currently
clears it unconditionally.

Similarly, if the AP is stopped while csa_up_pending is set (for example
on a CSA finalize failure), ath11k_control_beaconing() sends WMI_VDEV_DOWN
to a non-up vdev and leaves csa_up_pending set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798010044.gi=
t.julius@bairaktaris.de?part=3D5
