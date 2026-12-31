Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728490;
	b=Lx37l2W9CwIK/k3GS6UcKw2c6SJeaZlucr9QZB0w1Qwi0vZGbaJf3bI01zT1+JmqXcZt
	 AbHgLpTcP02Rl6s0aXxzXrfhpAoraD9iPnegVAd2OcCbIA4DtFcElJAViKjqEqXEaIR6+
	 J6sXIZOjQgTfog7FwUuLzJSTT03jX3IcLfpI0Ya0J6MG6PDn6GJMHqtDV1wttgPDNxqFS
	 ETwrTJaKfJaEwjXs3Q6z2v005pfaB+wcvSVPG3ds7Rxy9uIFpyO12DOh/HhfXppMBoRJG
	 XjnDw5uNg0AiHDsuqT2bX1W2yTs0x/99mzNZ1KR2LWbQRlwrrTQ6joIrN8KpeSHQrrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Naceh2cxmqb9J/PkkzolcwELj+3vfNSzA3zQDWwI1gE=;
	b=InffpEMO8NqNDmX6TRgw2YZ+rPQG4KV5uJAENe0vZE2Fk0/+L39jglOuupFl2e5C/Ru1
	 353yP8THr/b9D+Yp8etDLEhpIaIj87aWEWYqtJmVw8K7MwxcqLS8xuWxHVsaQdd1eZFiC
	 l4tjWp/AnuXkOnPjPrOat67nOfNNbgJojByJykG8FIYftknBqxS1WE5HvzSnUn3Ue9NH6
	 4tKY+XxefOnJXsLLr8/4BV9O1Qg9OucWO1xIS7swXU76YiBXkowZb7/oZ80VQzqt9H+bG
	 EmweeFDgnqLumUR85ThDrxTxaW2MOw/yoK2YPs8f4FmqWaur8woUD4QNCbTGL94MDHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=innecco.com;
	spf=pass smtp.mailfrom=innecco.com;
	dkim=pass header.d=innecco.com header.i=@innecco.com header.a=rsa-sha256 header.s=googleInnecco header.b=iQhlHisk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F079606A31F
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 14:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=innecco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innecco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=innecco.com header.i=@innecco.com header.a=rsa-sha256 header.s=googleInnecco header.b=iQhlHisk
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a411955eceso99622241.2
        for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 06:48:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798728488; cv=none;
        d=google.com; s=arc-20260327;
        b=VKgyBizthCze7LGCcd57kh25Uxa7K2UJ+jMpbuBCcezOFF+pufKKmYaw01Yg5/XyT6
         AFNlgbM2yJCQtDLqe06LwXlm+ny3VUQqc29QyU5K31Xwp7zEht2FPlyD3yjwHpLhVksD
         1/zFY12/xQjqn3sJzjC+yEveOb6da2JWn56SOI67i4XIdNX86ZRZO/CQqHY/kxlN8OsY
         n9SsFAx1rrqLhWuwujLhzRVbNMGPkChXiyEG3R7TgE8nKPF9ltZ4Qcep324YXl47VeAA
         ycSvaJwr1uNu5vsnMDfcW9M2SvCp//pnqQbgiAjZHlqc0sJXD0LQb2NKaBr4nJYEpLrS
         QXlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Naceh2cxmqb9J/PkkzolcwELj+3vfNSzA3zQDWwI1gE=;
        fh=Glz5djMVZr+EUvOh/50IFOsnZVqmAkpqS1ewO6Bfwc4=;
        b=UaFviCAbGpkmU9Yok1vaiYu2QF0m721eZyxyLp2+C7Ez2U20WGpaRoY1IhwusNlXCw
         F0Bfab4aoeTtW/oSP/aS6FTpUCvyK+MODxAPkfKsfzx313BJxIB35zzwcqtMYeEdBIos
         GAiND/TAc+XBPoIOAhNLYUtK/oaJU3YCgsFA2csFP51tVWw0KLV5BSJDw8rYU+Ad/cLH
         ZoohEabKkJXzh3jHnDfrHzY0NVEAi1cWWGZ+l0/Ik0vl/gMzlWRgmXImBXzuh3CH1Cdb
         NIyVmc/Di04ORNqKXPU4WlNYlqZdaCVHscQVV0sHvPsvS69zcCTd64OhQb01dUu1EoKo
         +8oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=innecco.com; s=googleInnecco; t=1798728488; x=1799333288; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Naceh2cxmqb9J/PkkzolcwELj+3vfNSzA3zQDWwI1gE=;
        b=iQhlHiskb573iuaBo1wkIYoz3aot7T8b2u7kt2/sBdRSVw2cW1Xe6T+nkkBEyyE0fG
         oENnT+RNTitqmHgo65U8Fy9J3zah+GscibFlP+jifm6U1zlXf83TAWlWgqKz+Q12NMzU
         1DDKJq0PnCrQQQPHIJmMd0S80U7DO4ImZwzfo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728488; x=1799333288;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Naceh2cxmqb9J/PkkzolcwELj+3vfNSzA3zQDWwI1gE=;
        b=2a16J5zK2AbfspFofDH41VHqouC7R5G8WzJGhIgzhYWZkIR92p7lO6WsCmEEIEeAOo
         FSDBIhIitJAZbKyUJSkk0FH0N3xckYGYE2j21yLr+R0/GigFTiuf65KrhdgJ86AD1OJe
         iJvTQTF6D+qImbi8Cvb/12S2oUJks9BSZa0vVfibYQWrEEbP230sTIc3+I3Bpk9iprsy
         732z7eQX3Byo4ftK1dSEyuJmQJJJ79xHL6B8HMbWSzDAThKEPV8li+h3DDjJ5mZw7OXo
         w645jiP8Z1vfOO70OY8JSdvIxPvgrarOrPEqNWyKA3p19lxrgErUslIY6tCyeECbAbvr
         Loow==
X-Gm-Message-State: AB4q+uGPfOMIIfOp1lBPshoLroIkss8yQ0RztN3yywvZ2GGoh8NyHhfg
	1el9kl8mPF8fl0JSczUgo6MnB3r1qSMh0npoNUqvDI5UbFLK0vRlo7iLKsZNOFrRtxjDZJnvPkM
	oFDv9AA6ura3DhTGF5N10ycAurJ8Ln35i7AXDnNlx
X-Gm-Gg: AZFdTZfNoXdCS0TS8xHEQK4TWu31hH/TsK/6+cezCHLgJFMIqxpRt9/Czlo12hqXeZ6
	jxpGdRS6ZuIzbEqxENVU4PeF/mF3oebBpc+Sy17sgONeN1Ujuh/j7+Dey7NVOVDHzIkEwTHC2JV
	9wmMa01ZDFMDLG7m5Y+upjG8vNGc/FFMJjdvTptgNBCGoGcPet8gL/sRgzo7HqlYA8vUdb53Qwi
	zAOFTkfdv8j2np2/yoTfkncMubyG7U9CHtbIRnUKepJVx5NzkvHURiAAEizRqUpZeShAi5KnN7L
	xTEUBr1wyX2YwQnPmNbgGTM/UCdBPqdChRE+x0iXGvBMd/Spu7AQDvVyAfTst4QY9BDDMmXU0KW
	pcX8vin3PV8ZA6zh0hbI/jJ9tqUq90/cjWZHUrowO4BSxEppgQITy/ow51VJUZGpp7TzIMt/KNZ
	Hvoo/K+vAJ70Tba5iupLG21lNs0AaFkEH8+jGltOLAv40gmL7SHpehD5VuYCVbbnecVk0V8AL9H
	QKJQ3naqNir1tJWaim0/0tdr1D/5P7U93TyF+pQ1XRM8Yzwy45P0hntzFDahpqO6Yrxxtit6dAK
	fVTA
X-Received: by 2002:a05:6102:808e:b0:7da:daa1:48b5 with SMTP id
 ada2fe7eead31-7ddc004080dmr6451738137.27.1798728488544; Thu, 31 Dec 2026
 06:48:08 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com>
 <4e36e029-f3f4-414a-a284-3281a30d8639@gmx.de> <CAMPEZVL1a+0HEm+VVyXtDozE8F87WvTQgLLjdbEyawsbUjwz9w@mail.gmail.com>
 <6a02da60-90c9-4db4-a453-a6f4edebce88@gmx.de>
In-Reply-To: <6a02da60-90c9-4db4-a453-a6f4edebce88@gmx.de>
From: Pedro Mac Dowell Innecco <pedro@innecco.com>
Date: Thu, 31 Dec 2026 14:47:42 +0000
X-Gm-Features: Aa3M54r3vfwvkpnv2t9R5J1ksJ3okJQlj2y3t2QbioNP6f3pCGckwVhdPESNXq8
Message-ID: <CAMPEZVKBdx0tBqKsiUsrRYMMz_EP0AZs3kA8oWysCMUM5Y5JBQ@mail.gmail.com>
Subject: Re: [BUG] hwmon: dell-smm: Incorrect fan speed readings on Dell XPS L702X
To: Armin Wolf <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the driver. I tested it on my Dell XPS 17 L702X running
Fedora 45, kernel 7.3.11-300.fc45.x86_64.

It works. I loaded both modules directly with insmod, without passing
either fan_max or fan_mult. Here are three consecutive readings from
fan1_input for each module, in RPM:

  Stock Fedora driver: 72840, 72840, 72840
  Your driver:          2722,  2961,  2495

After restoring the stock driver with my usual fan_mult=1 workaround,
I got 2428 RPM.

Thanks,
P.



On Thu, 31 Dec 2026 00:22:35 +0100, Armin Wolf <W_Armin@gmx.de> wrote:
> Am 30.12.26 um 23:30 schrieb Pedro Mac Dowell Innecco:
>
> > Hi Armin,
> >
> > Thanks for looking into this. I've attached
> > dmidecode-L702X-redacted.txt. It includes all 72 record headers and
> > the original manufacturer and product strings. I redacted identifiers
> > and password status fields and omitted the contents of the OEM and
> > system configuration records.
> >
> > The cooling device entry (type 27) lists a nominal speed of 0 rpm.
> >
> > I'd be happy to test a patch with my local fan_mult=1 override removed.
> >
> > Thanks,
> > P.
>
> Hi,
>
> i attached a patched version of the driver, can you check if it
> works without the fan_max module parameter?
>
> Thanks,
> Armin Wolf
>
> > On Mon, 28 Dec 2026 21:24:23 +0100, Armin Wolf <W_Armin@gmx.de> wrote:
> >> Am 23.12.26 um 23:43 schrieb Pedro Mac Dowell Innecco:
> >>
> >>> Hi,
> >>>
> >>> I noticed that my Dell XPS 17 L702X reports fan speeds between 73,500
> >>> and 117,180 RPM under Linux.
> >>>
> >>> Setting fan_mult=1 fixes the readings.
> >>>
> >>> My system details are:
> >>>
> >>> - Dell Inc. / Dell System XPS L702X
> >>> - BIOS A19 (unlocked menus / mod)
> >>> - Fedora 45, kernel 7.3.9-300.fc45.x86_64
> >>>
> >>> I tested the driver with and without the parameter, with dynamic
> >>> debugging enabled. In both cases, the BIOS returned the same fan speed
> >>> value (0x0992, or 2450).
> >>>
> >>> The readings were:
> >>>
> >>> Default configuration    73500 RPM
> >>> fan_mult=1                2450 RPM
> >>> Restored defaults        73500 RPM
> >>>
> >>> I also noticed that the nominal fan speed query returned:
> >>>
> >>> SMM(0x04a3 0x0000) = 0x04a3 status: 0
> >>>
> >>> There were no further nominal speed queries after that.
> >>>
> >>> The workaround solves the issue for me, but I thought it was worth
> >>> reporting in case it affects other models as well. I'm happy to
> >>> provide additional information or test a patch if needed.
> >>>
> >>> I used AI assistance to investigate the issue. All measurements were
> >>> taken on my laptop.
> >>>
> >>> Thanks,
> >>> P.
> >> Hi,
> >>
> >> it seems that your machine does not support nominal fan speed queries (0x04A3),
> >> so auto detection of fan_mult does not work.
> >>
> >> We can add a quirk for your device, can you share the full output of dmidecode?
> >>
> >> Thanks,
> >> Armin Wolf
