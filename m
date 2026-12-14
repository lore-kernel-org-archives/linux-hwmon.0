Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272633;
	b=F9A+NN8OCUui/1+uYBbqDUO0IL0HbYFxdOgei//LPOq3eS7T8gb8rg2/aPmD2DKK460V
	 FtwFBHWyAhAHmAeM+du6BOVHwIc9DG99deZZ98DmTCnHHXelu4Ze5qP/pfW3M8HKfXVe5
	 ne5KlQY7ABLxQRvm7wZu8jfcjv6ZZDTgMdkU4y5XzsSuaemYMP/QYJrn4EIhCxQZuF2I9
	 hQ75exK+N0GBYmfHdScnZ8XeYXdNKBjRBqA7WpgAG3x6SNuv3A2pFgxgd4Uq3H/w/dlJX
	 I/WSkagLCdoxk7jdlrjmpp156QvMJpAz5ZeOObFO3Cy2aLG11M0MncqLXGVi9wj90kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
	b=2pNVJXSIPYfR1pGdeZr+b3DU8QP/zYmHCgnkzIrqiatIXOsHvAhil5/b1WBuVs86jiG4
	 Pf9URp8+dm5K8EyXZy1orc35bp/9ujbPteQQO+LxmvxRTUttW1Uc1UxBSHmuLumlSTgz4
	 56MdKg9sz6F/j6zd8JfmYSZvlzWqTPKia0HTEZ4i1iQqU+ANR7SFwr51LjEdefTZULtMW
	 3k8xKuyjbHFFV0g8BKDGxsjBEhQW7T2/tNY4of+9LAFqDY/7snFbGREmumxLbZkpA2Qrb
	 tnuUliNpZTLbhCn6e8+chwKmYMG6PjiAOdooMG+QH7j5pqfoyasU0xQ9UNCLFvngrgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOx58LG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3092606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 18:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3092606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOx58LG9
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71702e8143cso1208373eaf.0
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 10:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272631; cv=none;
        d=google.com; s=arc-20260327;
        b=jJgOcbUgrJZbscvqg/Rntkk1n+EoqPVfcP/k8X30RicTMqjagxPM7ZxO/fvCT4/mB9
         yOoJiBpvlAx/1daixOjoC7MipL9Ns7vtANVnBz8JreKWVTge288C8OlsuF8OJLyhiMub
         wxicNINOjTthigEiHawXkL3DE0QHATZrUNk47yctrHl+rkZLrBEVVP2vNOwSyyglkbnJ
         +/MbbecZeeusAKuizzG61paerFAGfWDgjl4XAjCCYkSOrzQXYPuW0UrqmywOFlArOh4g
         tOdJVs1ePQzKLAx68g+X9dgtlIDVUPg171v1XkmBXCvCDPfZn2KPz3xyWqDl4MdhZqRM
         KICA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        fh=vL8X19Ve8iUfsOZ6V7EFtge1VNOXw2Jot+GlwGnwtMI=;
        b=eI9EaZ3sTRDe5FzUKj6pMRDPP7kFFezGVYp+hwJVAjopXyjSVHVwVS8CI9343M640Q
         eF+KdiMz4QViBocWOHAKIS/Oo6r8pQVlNLLnBJaEhFbXzFM4Xr6mO0/HZ5QLnMkjRaLX
         X1Inu9NlGQ28kujjwQjb6kja7oqWGBjcgofpJ9m36g0FYluHbB5E4Vr7WV6SzjF/5tHx
         SbQWCwPZfXJEZVOeDlFMmzDfxv0m2+vq7yOjFgbhAFvI/kr15QioIWlV+muk1YoxgExZ
         Iexo6gb9Ray0B0bxQYews6LXQUqSjcoMzsfKlbYUQTQfM/l6C8jyYs4WTicOjvUKFRVN
         W0lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272631; x=1797877431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        b=pOx58LG9Z3DyyBfnNz63aqTu2nm7LFqLd6Z3Y0hCeoqDvGEcdg3dbk6xkAPEraQ9hE
         j0ARAy5n4AWtIAmZWqWk3petrpUvKQtzbS89rbbjsKRgD/475fE7bq4shmRAoFOKHgso
         T9JVaaCXJUSIlW5jVopPcPwTteq8hUQ9e9CCz1GpbidxtDmms4P15pKSDMlJeFGt26e8
         NoM7g31LQ69B8M/IvojCDBXSE+Eq4TvDwFdW/Ff+GA5+yTWfVV+2lNeXiyRn7c1b0Iak
         ovWzrByAO8zMQ3pRrfE4Rn6oilu/+2diQa7P/oKYeVj1jvKv1za8fpqhxE2OF7M+ZTp+
         kHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272631; x=1797877431;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        b=EU/nGcqyFlRU/VtUgJGBuY+8HbI/YM2VBpDoxXrZt+UbCBLScu+WRzlEXbZKDn/8Hk
         wBprjtRKg1v1KFKwpTIIrPaNGoPAmO/TYKi5BRpkXVao+sQdRn9BdsmWUsIsr/s2cx0v
         CtZjLVw0yj5WLsEPVglIj3GXaisZvj3+mDPRkbBjo3MFGp4ueQ8G/HQaBYZxeyCDOHYG
         SxoYv8uWw3PnFGvnBtfnYD7SdofxvlskG9yZ7X7dtHR9BNITMqpTexz0bpAuG1Vt53mw
         XdSJpG6HAGAzwxmh5aSkZZfXqPi9FKdr2OotkfR8Oea/1cHEkPVcMp1lHBNLRQdzwa4T
         CXVg==
X-Forwarded-Encrypted: i=1; AL+hErGcQDYjA2lTlK6keOHoSECuN61FMV7nyZ3Xg9iG2ppXv5bLHXqBtSylnNiJ4+1+Dh81NLTXb72Zk8xayA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+65/ScWXkt3KuMrpkHjzFWCl6MWdwHe07k1ZtARzdVsmMTfHS/
	ZXhFPf8t0hrKlIcGAQg7IJ7fMvtupIma/ktOpn0Jvs8U7WZZBMxPB6EKDmqCceYf/eTl3h4XAmP
	Ua/z46/z0Z0CxCN+eikRl4oMA24VrAcI=
X-Gm-Gg: AZFdTZcBIjpsYu0M87vGh4MLCwLM3ZErfHoAkZpmHKnnCeyHqvNHpReB21j6DDF+gOk
	O1PZM6QRPPuHnoK6LnEMjzm+25GZCVmAiWXXl6OEVR9R+WG0VSByREOW6oiCYPpIiMBKH5Tm8Ps
	cgkjUg2xenAZ1b9Z0cHqcKTujoTDNKBgwxN++uxUUqxIkRArx9WgkXmHJtoU4JarACC/LPIi+9V
	pWLDFt+0ITWoY7DGSk2mHM1KOlV5/0ZWhuDorl/2os7aWCY/qOhKYE0hrCMI+hn+VUPUvqglATx
	Up2DWmLnojLKo7yW9YBqTCuA6mnqsMZg+JJr+2A/mTVMq7/b/5uBc3ZQItcl9R5ZIs3FkPMB7Xb
	T+H8EmulADi/zH4kxcbbj5Umvt3ghfzJ5nQSeG55sBKJAjsTMQY04VMoEq9g62ntYOpk4fRhurA
	d+crCAGb9fg/Qeam7/nxDn/bDt9SQ=
X-Received: by 2002:a05:6820:8598:10b0:71d:804:2aa4 with SMTP id
 006d021491bc7-71d08043257mr353323eaf.7.1797272631330; Mon, 14 Dec 2026
 10:23:51 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net> <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net> <ayAE0GURvcfXbmrC@black.igk.intel.com>
 <CANOyQmGYR_UVak0be-SRq86n8i_535u77n4ZGAmSKFSz4QaBog@mail.gmail.com> <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
In-Reply-To: <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:23:38 +1100
X-Gm-Features: Aa3M54rl2BPBqcgfldASTYWFKFSPF-nEZ7ItWh09OJd38KAPZvOU-eGXi-IP-dM
Message-ID: <CANOyQmEYNrEhKGjme2c7qUEfJXaUt+WD3pHfAjuFYiL=KxphRw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: Guenter Roeck <linux@roeck-us.net>
Cc: andriy.shevchenko@intel.com, dave.hansen@intel.com, jdelvare@suse.com, 
	dave.hansen@linux.intel.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, asafbertizlioglu@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sure :)

On Tue, Dec 15, 2026 at 3:05=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
> Oh, I will most definitely do that. Either case, as you may have noticed,
> I suggested to Andy to send an official NACK to your patch. We'll see
> how to proceed if/when he does that.
Thanks,
Aveline
