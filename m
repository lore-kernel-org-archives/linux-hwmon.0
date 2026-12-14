Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262564;
	b=TtAVlu/sW8bu5BJ5GodOfrTsfxs5L5j9WhpxFlcHNzvXDjuHy7tapfIGFLraZN4BAwv9
	 6j2Eh9zGhQfJ4VoruLxN9lBnoOTfm4kfpcY68kymOrFJLKn1BFrrdpe61cUs14iSdbd9k
	 EYdC/FR8RhiatAkywcMSk/FC934T4fHaiurH9P2cI/N1PIgkpYo+GSwABQWorwMIDqtl2
	 TeG+CeKhvHqmiP6eeeLEU3MnZm2zJJHd+ei7T2/2jPYXWVIQCdwVRaOySSGWsKJF7k5ya
	 8fgYvdmhPIFcOzWPBGygfg8uiA/9mdURfrGu7hkhk2mRKHJ7DS/8FmLMHMngh0VabyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
	b=Z66Kquawls5AjXl1125EhJI4ADriWC6FJU9A3uHyNcItop4h7jG6TLpXGZZZCBhGzgrN
	 vt3FPjXr8DxXQkfPCXRRCNXUaKHGUwq9ddhKheIiqp4SeCdpgAWK3ZM8/IRgVUKyGMPKh
	 +n+CoR7CJX1BGGE3OOH5q74ciO7SpwVZ5c7RXFq8qPuV2CTxcdhRLzx4wDBq1mcCPJWeH
	 DG1FFh9V6SOTVK1CPi373vOmsQF2Sjnmcbx52cCEBImYjxfvGeTRHgu4YGingvVLWhcXA
	 O9756lAYfPVFbJCLsCCn33w4QvATIWBbOIvzWcPk/GW9AVp/n9cSliMyZ21EM3WZXUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mn/RoXI2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73306606A336
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 15:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73306606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn/RoXI2
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso912629eaf.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 07:36:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262563; cv=none;
        d=google.com; s=arc-20260327;
        b=CxEEcGstOkld1X1/mf73wkjNJmi2bjGng1SCV2skm00kZKPeD83U1KrRtAaK+nCPAG
         wM2yZdkYTe+Y0IVLvb7FO9DaF50MQEwL9ewQ3P0OZNGXTUt5wp2xDisRluLXuZB5GO/s
         vNCFKl4P/VvqEA3ChIZGkRUynXMN4FIsP70xW7yvwVZ1KkWU7pdZJsTJ3c9t3MJoHQFS
         wySNaa+WmylPQX8YLKwwVZ3cGWnMBiP0VP/NLMGKPZD0lSnIM534w22sAXlkRtsqbk7R
         4jksPvu1AowsfQ51GYjpdrHrLYG9z76Actl+ML9AGrU7bBLG3pka+DTv64D7Z701uau8
         4z1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        fh=fAYXuJ+24qS3saK+XSCSITLYwAvwI0Bxiq8j+69SoO8=;
        b=P5tIvP4+2swppS1BvXN4BuVfrJ9kez73czGQ7HhCDwE1EBWto53wgTgjPVJlRf/Enf
         bwSmFZgUfSk3fY0xddpoS/rMWwEw2VQHsgwfpiVbda5iB1ZPLXrc3bmKSi2xFhmNG8Zr
         QWh0Ky+rleQREYYM9OPj/rlQjz2kvpaGeqA91xHwagbOq+529VI+Dx9qZgcgOzoMtTo3
         ThCWYgr0H8fDX5fA/t4n1WrW+A+yLBrSHasgIX88cSpECl2XfEMWuufJ5LIBU2GxuxNJ
         EHWmrMK+XBaBZk9r3uc/E1eBsrPTS5AQD6mCryjrjWkCjMTB9C0y0vsgnu7D55wuqaLz
         EHjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262563; x=1797867363; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        b=Mn/RoXI29OPT7pjwScsxm1+9ZrMDCyLbG+qhp8E1wGjD9qTxdh24r0WKuQjCctqadm
         uERf4tE/U0teC9BtunUdhMnoz2nA6DIwYzpjNlt4kuN2qF0ZKR7/CKTqkKTEeOAtdUlJ
         X/UY+CBOrhWwP5XuGUynt/0Rdq9Z5cE0li+JsLC9uFskPvNHxYbq4xWxVJ0g3E40sLN3
         UYI205LxtCuvCw5x0rKbWn55kPOuHn1Xfo9z+u3laL8dp4h4Q5rg5eKJLqRuEt/fc4zC
         d1A7+YVwOdluF5TgnghJiFNtytDTHOe6hmVQ4UrLzr51vKqDpEdXKpwniHCGtAGlEslJ
         osOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262563; x=1797867363;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        b=jyRIAbZsuuKqouKM56vQHAoLhaa88FDyOOlTuXBmf8VJ1vOEw4mLgDe2367rFtOnv3
         mUAXPDSopXUlPrvnYO9TSNsiGn0PpHaEsxMfrokWSMvSZMXumiTM+CVlK4Ih8NuGEDqE
         XsDYNt5/JSFLlr1IukzF3K9Jwcu6G+Q/uH0i5Wrt4sa5W0x7Q2RjNOMzimN2F7m8TatO
         ADtGgZGBbU/kBtcqBZO/ByUJMj1eY64yo4vhihZgOgIiWcooasAOnyB46XmogGSgtutn
         T0Eey90qz7pLUf9o7t6jxLSQOpRDMy0avznX5TUD/MDvJlLrdorxtfkCYcRGKWMMKH4o
         /LsQ==
X-Forwarded-Encrypted: i=1; AL+hErGHkWN4gpgKyNJ4Ne5mc8uPbMcPF/C2XWf9SrG2LjaPmROtIVFiYgllDIeoQ7K+WpgwFgWyXQ+r5MRDpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8daQeodi8cvpVLEPNoYg5yJgNd6hJcmROqCj1cSKWqmh7K53o
	05E/G7MQvEMAX8MKIEEkIGSBElxe5cbBU0x3cFHEnaVVThi9oGf2bLZDY/tjgdSWFyqArcXSo1Z
	qWrPTpehk3aXAZ0SpNHLBPV/+qEXl14k=
X-Gm-Gg: AZFdTZe0fFhGy+aznq3oOwMIWwH0ZARyWz2eS2zlA6VzOM74GdWuIMlXp+y5o4C6Pc9
	03UsHZ7TuEgaxn4ouMchEd7wjgqyB0SYu3+IUqwS+YWzauZCpW8/Wp8Ge6YI4xjkRyxCxmsx2+5
	0x86A0hp7nh5qMOHcgQ/O95ssvsVDVze6PgOOiz6CJtf3fpaS9g9unfLvOjV0/rnbJ9dOJ23wJB
	o1zxQDI/+lBr6LkyeR2PGyVv0cX2tdFYE5m9NGHRF3Q4AXniBtAbXfhfwMfxLaI9Qa2Cx0pAQxt
	QlkVzNfjs6Q/YUPVEo3X9aOExRv/uJyJdcc9zH8qWYzJ3rsPZhevmwMQYWScrvQQGIjN9Mjwci4
	4vuLf2Y1Dy95M/SZ65jZgLewRQYn31qAUUHQz9FxVIm5LqxecKUBazcgW197QLv3rn2BsZWGm16
	25Dbqrjrq7W6Ob6YGfFmRGdgbR/0qfFccGZrIwOvOwmLvEg4Ez
X-Received: by 2002:a05:6820:a07:b0:71b:d0a8:7ab6 with SMTP id
 006d021491bc7-71c5fc285ccmr6835197eaf.85.1797262563225; Mon, 14 Dec 2026
 07:36:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:02 -0500
In-Reply-To: <ayAE0GURvcfXbmrC@black.igk.intel.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net> <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net> <ayAE0GURvcfXbmrC@black.igk.intel.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 10:36:02 -0500
X-Gm-Features: Aa3M54oG7I6wyqaeOTTaY4rLDDu2ygrawjgH_HSX6eRMO29bH2QrnNgi4OLCiHE
Message-ID: <CANOyQmGYR_UVak0be-SRq86n8i_535u77n4ZGAmSKFSz4QaBog@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: andriy.shevchenko@intel.com
Cc: linux@roeck-us.net, dave.hansen@intel.com, jdelvare@suse.com, 
	dave.hansen@linux.intel.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, asafbertizlioglu@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

> So, TL;DR: my point is that having somebody without a
> record in MAINTAINERS is a bold step.

That's a fair point. I've been actively contributing to the MM
subsystem for some time. Of course, this doesn't substitute for
experience with coretemp, but I hope my existing contributions can
provide some context here.

I volunteered to maintain coretemp because it was orphaned and I'd
like to help reduce Guenter's workload. I'm certainly happy to have
him keep a close eye on my work, as he suggested.

Any advice would be appreciated :)

Thanks,
Aveline

On Mon, 14 Dec 2026 16:01:36 +0100, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> On Fri, Dec 11, 2026 at 07:35:14AM -0800, Guenter Roeck wrote:
> > On 12/11/26 07:18, Dave Hansen wrote:
> > > On 12/11/26 06:08, Guenter Roeck wrote:
> > > > On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
> > > > > The coretemp driver is orphaned. I'd like to volunteer to maintain it
> > > > > and share the workload with the hwmon maintainers.
> > > > >
> > > > > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > > > Sure, why not. Applied.
> > > >
> > > > Asaf, if you would like to add yourself as maintainer as well,
> > > > please feel free to do so.
> > >
> > > Not my subsystem, but I was cc'd on this, so I'll offer my opinion.
> > >
> > > Aveline, it's great you're contributing and volunteering. We as
> > > maintainers need *lots* of help from other humans these days. But the
> > > way I'd ideally like this to happen is to see a record of contributions
> > > over months or years _followed_ by recognition in the MAINTAINERS file.
> > >
> > > A quick git log shows a single contribution from you to the area:
> > >
> > > coretemp.c | 9 +++++----
> > > 1 file changed, 5 insertions(+), 4 deletions(-)
> > >
> > > commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
> > > Author: Aveline Noir <jm5905938@gmail.com>
> > > Date: Sat Dec 5 17:12:43 2026 +1100
> > >
> > > hwmon: (coretemp) Fix missing sensors with uneven core...
> > >
> > > This is a good start, but timed a bit early for a "M:" entry. Maybe
> > > starting as a reviewer would be more appropriate.
> >
> > In general I would agree, but I am starved. At this point I am willing
> > to accept the risk of adding sub-maintainers early and monitoring them
> > closely over having to deal with the entire subsystem myself. In a perfect
> > world, someone from Intel would maintain this driver.
>
> Indeed, but not everybody is familiar with it.
>
> > They don't, so I'll take what I can get.
>
> What I wanted to say is that having a person in MAINTAINERS database goes
> beyond just a help or co-maintainership. For example, it gives some permissions
> over Sashiko dashboard. Another example, it gives some right to get some
> HW for free (I dunno who is sponsoring that, perhaps LF). I deliberately don't
> share much details to avoid any possible abuse of that information, not that
> it's hidden too well. So, TL;DR: my point is that having somebody without a
> record in MAINTAINERS is a bold step.
>
> --
> With Best Regards,
> Andy Shevchenko
