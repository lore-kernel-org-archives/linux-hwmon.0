Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612973;
	b=CqndV1d7WISXjkxb0K9aPoNySpBUCTLUyofWMgCmo6QBSTfcmeLQodiBF0bIaXno0dU1
	 Pws67Od3yfDN+7beawEDI46SykwOWCqpoDQEYUAv6DpE0/pZkZ9GSC3KcmTctgM80M4y9
	 MA1bR7nlpZt2gNR5hFzU2T+bABPI5b2T9hvhCTWIqVmAlt/R8k/LzWH4B1M5305naj4yS
	 tYMyrLt0mIjfnzLfS3xhPKz8zjLAbp3OecmXrjxLTUdRBgQVS8lzc8Jmm0G2fnqFp/O0s
	 5ERUk5l1+kb8b2msGdCA0r1UGSHTAiqdeoekEEK215QUSAQMzRGpo7/fLFRs5xmA68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
	b=xwAk2TQI2iPnsI9slGiTfG4o+McTxeXCWEmueZ0T2RB8PqDmPacZJLItZ7cTaXhtf2DF
	 RRjEiNhJO9FOq7BnA5Vh9i89ZJV6D7sxZFCmwSikZGgFwO7TBxIgIuFeXSZySihuyiPQ5
	 1lXCJAqywJGETEi9RXIzniNitIz8ldEj16WmyiJGGN6JOYoUikJMO9OSpeVTe0IEHVYAW
	 Y/RuDJxlbvH1yG3aY/y5bh7HcPMBBD2L1+1XS9GVEmA5WlV3OgzQBL1Zf/T3SvLZX3UzJ
	 A5ZpKbDJvsYoN3eGjbDlCmu0l+315vycwguiwFGqe+YYETA/u/UglzQzzaro7cCZUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kRuuHEH1;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B69606A333
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 16:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B69606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kRuuHEH1
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso17762255e9.2
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 08:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797612971; x=1798217771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
        b=kRuuHEH1dP0Y9c1OURkQ78GZI9zcVpAAVrjCYnFIM0ufXwV38ALjewx80rNHqEKe7u
         D0a1kunYJ/E+lJd6Q9Zf/MJ5aMdrRc92EyhjywaRMqmB4wGL6YMQA2AQAcnwdPX1BN5P
         MsYAa6LLHiWXpr18N6RBxxZ0iOrtuUga03EJmLFynB923w0Ca+I3RRXZ3tcLQRK1f3L5
         6ZjDURubLMNfqELqxz+nHQZqXzIyP+E6dqWDtZZcZdXPPcqYS0DhC2PaoHYje+ZVntaa
         EO0nXqVciuroyq7rXNZZPljsHUYUG0Ma0wluMH8wqovkje+JN47rrZEePjf+zc5tT+a6
         dcpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612971; x=1798217771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
        b=eeIaOv2ncWiKH7Q+XZFGx6fOC9GFfci4n2ig3ZL9xszixIcRbBlV1a6tYjLITRPtEH
         0GkVcIk2p6Ql0DAtYypRj2JqcZfBjqDcxqnqU/ebc7Lpn7t7pAXeVpOf8lDRXjeHhjJo
         xwSF0AhUa1fC7dFvEiTEY6X5YpyKZ2y79wzMB2BI/+82xJbeNhJXWJ9fRjQkxxo0yEA/
         gtZMz7pgLgSACMlGFBi5RjmIf6V9MfP4W0lQXS2uy4mYkPqC8nPcP6GgNSDA42D4main
         1MgMvL1dAF6d/5PqGmM2Pkk8vMWT8NXy7GodzEXjB/7pvqcFva6HUgeqLETKzcL+ZKq8
         /eOg==
X-Gm-Message-State: AB4q+uHEeL5jihpD2ywf/oA3M7Qj96o7wD4pdmBxs8faDczIxKLE/XI7
	hYRrk5pghyGRsrNDz9Ur0PFI5ROXtjPgORvdh9m9MLHgHqrUbfeW4gi6yxO34N6YBcE=
X-Gm-Gg: AZFdTZdO6e60YfAU3pzcqb8rKoV0K0GCcBvmCtRqytvUnmliYnUIyDPpxXpcD6OHS64
	FagPCJqYKA2SOlINmayleEdacjmOLK5y1aYnliFsBDlfHIWdutZthXHEPHZiKTDnOGvSARw0IUQ
	VFsB/HdEtRtq9kuE5xZqOOyk+wZxDHdVw/K3lnsQCsUPLF4MPD6DG4wtrIRbHarzctAzexft/S5
	3gOfBcyATNh5jv3HMG+HBAx4pB85D/9auZrhSQmbDj5ZMQgfSzqndFlWTgTWCxPNPQG0AQbeMBM
	lfY5td5ImoJxshJ4DysAsRlMwd0i8LJbQKayvQlteyFU6/U6pT//qFLHh0fEwiB+zPkHlwn1vx+
	wn5sKpLoMQfk70TuZDZ3Frw87rO+Y2ScqvoG+dO4QzJbWBdJNka4dbL3rv3VaEgljV/2hwnJMGa
	j6QrUgOMONGBojI9TWx/Au2i9jCwGZdjH8RIaAlU1g9dia9aETG93XLrz3W5pjjRAF9BuzVM7oe
	5+AgfIvUC1WwQvWbHCBqy1G1uMZXYla4L/OQmd+XDEmYaCdx6lUm7qm5E3VLyrcn6YOux9EagGf
	BrGIS2eoL13vmzXfUaUIw4QgqtLaNJV3q7hLkL2+3lc2mosL6+43myfo/EGjwQDxXDB5syMf6vj
	s40QznHifKenuWgcYNQ3XOn6o/x8NMCLqlEYFvQ==
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bda5f4f632mr59474005e9.16.1797612970903;
        Fri, 18 Dec 2026 08:56:10 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c323fsm8970285e9.10.2026.12.18.08.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:56:10 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:07 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference
 of_device_id array
Message-ID: <ayVlBdWsdALPe8MR@monoceros>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <2ae9f7d56c598661367e9af104704591ce0d6c75.1797606280.git.u.kleine-koenig@baylibre.com>
 <sashiko-outbox-278044@kernel.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="o5f4ecgivdvke34x"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-278044@kernel.org>


--o5f4ecgivdvke34x
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference
 of_device_id array
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 03:34:48PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: commit message references stale rebased commit SHA
>   bbb8f767c345
> --
>=20
> commit 3de37bbeb756a86a362c690ff4c3d54c5d4b56f8
> Author: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> hwmon: (pmbus/max20751) Unconditionally reference of_device_id array
>=20
> This commit drops of_match_ptr() around max20751_of_match in
> max20751_driver so the OF device ID table is always referenced.
>=20
> > Commit bbb8f767c345 ("hwmon: (max20751): Add OF device ID table") added
>=20
> [Severity: Low]
> Should this reference 517ea86ac675 ("hwmon: (max20751): Add OF device ID
> table") instead?  Commit bbb8f767c345 ("hwmon: (max20751): Add OF device
> ID table") is from a rebased branch and is not in the ancestry of this
> tree.

Oh indeed. I initially started to create this series on top of
next-20261216 and failed to notice this change when rebasing to
next-20261217.

I will wait with a resend until the offending commit makes it into
Linus's tree and fix accordingly.

Best regards
Uwe

--o5f4ecgivdvke34x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslZaQACgkQj4D7WH0S
/k5OmAf9ETpL9M294Y6+nRRSzS9fPo90/C4BtLPhfL92jdXTZYxeD3BkBihXqpUB
3BDRuaAOoFcVqXSeL/QJHv3ckhxprBYReXjScRbecSMAv17l4QFHkEzqQQwYRXTj
hEnFNI1ioCE2QKS3hWBlZrzymyUHtWheDZSYBgfdA14E4IJW7vmAKkyY9xzy1VAG
I4ttrhTe4ZYezLNijGVEzOkSVIor+zGrCfo7Qp3HxlL+GSaZGeF0a52BHKWsrQ7Y
gJWQPOoJ+6cBJv8zo91t3XpzQrMkbUS9uTiWj0LiI+tbuMiNvLDX/Y24uwNn2ZES
pt8kK1M0gUhiUX5/GLj1o0oFsnxB5w==
=J/C1
-----END PGP SIGNATURE-----

--o5f4ecgivdvke34x--
