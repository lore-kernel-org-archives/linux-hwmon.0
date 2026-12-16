Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457967;
	b=xomz0gwBKCGHJ6UlX2RaSK7GYpiCTm/A5CkmxSc5vBD6da2ENamYTMBv8Sthkp7x26Uq
	 bOPiS8RLsmWk4WjL5CeyTtVeq4KQJlpzy0IwGRLYsidJy/+1vqt858bGBMq4DsBKolwq6
	 uCzZ5Iig/6LY+uGINWE1dSMLmZOMm8q7GaESRA2+WUyfkaEFHTDzGWf9FhPsAyAtSsb4j
	 IMq3Mk/9Sga0M6uXXPbdKc/Us8T5WvbAwmaSoGZkbE/b3mgnmnbtiZ+8hnarR5FZ1rvZA
	 9e47qykBUqiq3446s+oguJiIV+GNCNxhRbXBNhyifY6H3k1YgiuWShLNtRNmu0yeh+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
	b=E4G+5HjXPepReH2SduYqh0l+gCafGZDOmxjJogUBFnPHun5aUsfZibRp0rbuMhTqdgeU
	 XGf32ANDljfTWqgxk+DWw1hiuZnnoa07uLNpmP3d7RcrZ0slffd2kg9T2whoQ8QGZVlL3
	 3NwhYxBUYUdTy9Nqd4t52VaHFgLKEeI0R7MJfxDw3Vz0rrzTPqW7GNDm73oz8ZUEZeb5j
	 TtTxQtJsU9lNSjXIu3+MnSe9GMhx1x+uxVrwADhxTsPemMhmjQySgaU06h/4KkNaRIxln
	 HwH3BgnqU4/z/Bal46Jn4hb+CKTwIZnmP8wvihxqedF2L4x17hsc2AKx8C6WuTZhmdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FMCf0/6N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F17606A338
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 21:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F17606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMCf0/6N
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso1236491fa.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457965; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/bq9nyPqVqUn98C3fpOqDayP1N6jJGW9vmlOL6BtmXvDsweSoPlzDh6HX10ImHb1T
         HFN/lWutaHgyvq4J3eRCj9hum31kK0XYy6VrMYFTvhJm89RvE6+v6CCeRWKrZKbVhE1E
         YavwBR6zmWCIQg3dp3ORUnrLtK58KKFyvYyAqq4ic1IYzWW4F6N5yIVfVyXUjT2AFiqd
         eyhxA8aadi8Iv2z0q+h3sNtDZGS4dx8tfY/8GTtkP/oGhf0DUQNmN3rdHrZCR7eRlVUZ
         DSq/SA5EHAmFPYS42suoY2bKHrXtbIPihoAcRv+RmKoXBkWE+h7OGKMKyvWiU4xlhYLb
         6DPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        fh=NXyD7NUb2akdNsAIaHIg6yDd0GHZ1OJu9lgTqcyIdBQ=;
        b=NcJYDQcc56hjxgR86JERLojf9pcEC0JYkax2336R29+uJZ4jrdOJbH+5NZCKA9NS0a
         a7XU7Je/1CmsGS+vyRZHQSgY3WVnkdwd1UAM/d++VIDIFdGXpRDT2kuU4yMbZb+treCq
         HiotItTK2rBNsJyg1mo0Pv3y1F0QRfeE99qgrCbCqmrQFBSYggjfR+FcPC2cILfK+MUe
         TOQDXAohuZv7MDfExsgbGYDZc8OKKiWaT23Ku0vSiXe4dJ0ODO5Vu/axdFzts5cYj4s/
         2Fe32IjOhzmGrgHhoWvPLfI7WjMpG8z55Ba3CE9nCfQnPNmpCs8R+tQyxta8KraVCEgI
         GnBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457965; x=1798062765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        b=FMCf0/6N4z3LhaJzlWgLSCTH1oUp2VjtLTuXCz+LsFfgjlaHEncP6rMCU9NihKIgsc
         d8McMP3zcXswPSuM/wz2apBvx+ly1GpYgKYd7Ir5Ah9vnStogloWRP8DNFzzxcLGf4JZ
         NbrTN3irgUa8qm6anYo9dINbgLBXa2/GC+DS+dUQviD/v6uPwVYoS+TzfRox+Wy7SmOe
         EDdUIyupV3yBKu27D03Zk9HYkn4QQrZ7XRkcM93mcC2W7JeZkx9WqFvycsBR7M6YVVZn
         As8MvnjwvNm1XHstBolHJDJkLe7SBPu/e2j8/1pKxoCQoCes5L2TlDvlL5nMrd8hVlA/
         8qZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457965; x=1798062765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        b=k8AuZTQ1OOZJAc9SrQau6b+aiv7BcFVlHxTGg9vXjnzH+yL46fLk12I4HeEzW7aJoK
         bGMQhNSFPtQMpXJmW1mIgOF2CmiGajU4b/PNpc/x+ggtb5wQWxfbNjep08H/g2JtsyeW
         wEopX3VPlxcQGwDR12an8s3SjrBTg8tiH/BObWFm7kHj/Fv3W3rRhAL3sRoBtkfUjlLe
         tBP4uZM77HqqSBlXTzAwzQdwf3i636Q+C3Bbr3YLMLpFRhERr6xDuP5h+PCo4VymBMBk
         0xDP+wP0GT9Xy7KjPhk0oJm29cRCyb5TS6F1bAWiRn0584efrrk24rpaiXb6uCagQA2x
         GT0Q==
X-Forwarded-Encrypted: i=1; AL+hErFxSexiFtCs1hqMTyIFP8IOKLvOf+NYo3RfRmz4eDhi/68qcJKUw7bI2OUWtwAJmKW9jih4+Z3oWkgcdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6JslUB7rYESBKhYcxMVmgZZZPauDLRxYFr3/mziYTxBpjBIkl
	QKUa1UYbqROs1WSMCX868BZ6idc9xjaL+mJ4A6WU7TNZ/agIcWJS4BG0//L91fxgDUQ63MfEu6N
	okMzFK1PD+P3G4kWTKZ0XbH3eiuqs6Lw=
X-Gm-Gg: AZFdTZc9niPsQ9xaSp+lY/BHsut50xttFVQnLPdSWYbvHEeVnCGOPoTpW9uHHm+onXX
	V7a31Xl2DOkpgQmWNesA24ZR8aJGauMY57S7wfTU5j7HpeuKGGMAscAuat59mbxMIdikFPgnVsp
	/pK788penJ4HBxe58KfBLffQa8o6mumDTaOiWgzbX3MpNDkc94T9mKlWyVBi/c3eq4+XT7FpX+d
	BVjQGK7cLj8P19dcnnszLZfQ/TvM/+TJNTyyXTkm9gWeZQjsNBWip3Lpt7Lqo48vdWZ6C8xsODC
	606Z7YVIh+boPLzVux6Bne/y8Dlghs54CKyZqLlN6CmEXlXgDr2ji1o7j4Hp6Tob5XvxrKUp/T+
	kIXzx7B0x8CTknbvQFsm3FBlJ8BxfFsCMIIeQ65xowB5RhpTPlXAkwnCxi5M1Fsxkdox5bklyWD
	fqGUsn1oawpLUt6j4kQH/Phuu4IZmFniDjn8pndiUwtGPAjd62GclcoprvyfV13Cc1NomJtDDuj
	MW2dJBj
X-Received: by 2002:a05:651c:3617:b0:3b9:ccae:4284 with SMTP id
 38308e7fff4ca-3ba071ec0a7mr10841641fa.7.1797457964242; Wed, 16 Dec 2026
 13:52:44 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com> <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
In-Reply-To: <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:31 +0100
X-Gm-Features: Aa3M54pQ1KHPAio3dO6cS0voY7CetC5ocqR6MaS49vVdMRFl9ub2yJAFds8fHSA
Message-ID: <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the
 MateBook 16s
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ayman Bagabas <ayman.bagabas@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"12313607@mail.sustech.edu.cn" <12313607@mail.sustech.edu.cn>, "denis@mfthesun.ru" <denis@mfthesun.ru>, 
	"cian.ruane1@gmail.com" <cian.ruane1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:06=E2=80=AFAM Eren =C3=96zen <erenozen@protonmail=
.com> wrote:
>
> Hi Christoph,
>
> A few of these overlap with work already on the list, so some pointers
> before you do a v2:

Hi Eren,

Thanks a lot for the pointers!
I had missed all of them. I tested everything on the CREF-XX today.

>
> 1/5: The symptom looks like the one  my charge-mode patch fixes on the
> MateBook 16 (CREM-WXX9) [1]. There, the driver's 0/100 ends up as 0/0
> in \SBTT, which puts the EC into charge mode 4 ("smart charge"). The EC
> then ignores the thresholds, but \GBTT keeps returning the old ones. v2
> writes through \SBCM in mode 1 instead and reports 0/100 when the EC is
> in a mode that ignores the thresholds.
>
> The CREF-XX ACPI dump on  linuxhw [5] has \GBCM/\SBCM too (same HWMI
> functions and argument layout), but they go through a different EC
> interface than on CREM, so I can't say whether v2 works there. It
> doesn't need a DMI entry, so it should bind on your machine as is.
> Could you give it a try? The raw \GBCM reply before and after
> disabling the limit with the in-tree driver would help too (as root):
>
>   echo 0x1603 > /sys/kernel/debug/huawei-wmi/arg
>   cat /sys/kernel/debug/huawei-wmi/call

With the in-tree driver \GBCM always returns 00 04 48 28 46, no matter
what is written with \SBTT. On AC at 83 %:
  60 80  -> discharging, \GBTT 3c 50, \GBCM 00 04 48 28 46
  0 100  -> charging,    \GBTT 3c 50, \GBCM 00 04 48 28 46

So on this machine limits set with \SBTT are enforced while \GBCM
reports mode 4.

Your v2 uses the \SBCM path here. Limits work, are read back and survive
suspend. Two problems:

- Writing "0 100" (mode 1, 0/0) does not resume charging. At 83 % on AC
  after "60 80", the battery kept discharging (watched for 60 s, seen
  four times), \GBCM 00 01 48 00 00. Charging resumes with mode 1 and
  0/100 (\GBTT then returns 00 64), with mode 4, or with \SBTT 0-100.
  Mode 0 is ignored.
- After the in-tree driver has set "60 80", your driver reports "0 100"
  while the limit is active, because \GBCM says mode 4 (see above).

Sending 0/100 instead of 0/0 in mode 1 would fix the first one here. Do
you know if that works on the CREM, too? If your patch can cover the
CREF-XX, I'm happy to drop my 1/5 and test your next version. I can send
the full log if you want.

> 2/5: Cian Ruane's keyboard backlight patch for the MateBook X Pro uses
> the same \GLIV/\SLIV commands and was applied to review-ilpo-next on
> Dec 14 [2]. Your \GLIV returns the level in percent, though, so the
> read side would need a per-model decode on top of it, plus your i8042
> part. Your base predates that commit, so 2/5 needs a rebase either way.

Confirmed. With a CREF-XX entry for quirk_kbd_backlight on top of
for-next, setting the level works, but the brightness reads 0/25/50
(\GLIV returns 0x00/0x32/0x64). I'll rebase and reduce the patch to the
DMI entry, the decode of the level and the i8042 filter for the
brightness_hw_changed notification.

> 3/5: For the \GFNS fan speeds, the honor-fmi hwmon driver has been the
> route so far: Denis Yakovlev's series adds DRA-XX to it, with Guenter's
> ack [3]. I tested it on CREM-WXX9 with an extra DMI entry, and CREF-XX
> could be added there the same way.

Fine with me, I'll drop 3/5. One issue: with a CREF-XX entry on top of
Denis' 5/5 the driver fails here:

  ACPI BIOS Error (bug): AE_AML_BUFFER_LIMIT, Field [IBUF] at bit
  offset/length 16/16 exceeds size of target Buffer (24 bits)
  ACPI Error: Aborting method \GFNS due to previous error

\GFNS on the CREF-XX takes a 16 bit field at offset 16, so it needs a
4 byte buffer, and honor-fmi passes 3 bytes. With { 0, 0, channel, 0 }
both fans are read correctly. I can't tell if the FMI-XX and DRA-XX
accept 4 bytes. If they do, I can send that change together with the
CREF-XX entry.

> 4/5: Fuwei Xie's v5 [4], which  I co-developed, does the same
> \GTUB/\STUB profile with capability detection instead of a DMI quirk,
> and also handles 0x2a6 and re-reads the mode on resume. It has been
> tested on CREM-WXX9, HONOR FMB-P and DRA-XX (Denis reported one issue
> with mode 3 that still needs a fix). A test on CREF-XX would be very
> welcome.

Works on the CREF-XX without any quirk: balanced/performance, switching
on AC, Fn+P is reported to user space, and after suspend it reads
balanced, which is the real state (the EC turns the turbo mode off on
suspend). Hotkeys, mic-mute LED, charge thresholds and Fn-lock still
work with the series. Two observations:
- On battery every write fails with -ENODEV, also writing "balanced"
  while it is balanced.
- Event 0x2bb is logged as an unknown key (same with the in-tree driver).

I'll drop my 4/5. Feel free to add
Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com>
for the CREF-XX to v5 3/3.

So my v2 will have the keyboard backlight patch and 5/5, plus 1/5
depending on how your patch turns out.

Thanks,
Christoph

> 5/5 doesn't overlap with anything I know of.
>
> [1] https://lore.kernel.org/all/20261214-huawei-wmi-charge-mode-v2-1-b8d4=
74b25711@protonmail.com/
> [2] https://lore.kernel.org/all/20261026131720.9885-1-cian.ruane1@gmail.c=
om/
> [3] https://lore.kernel.org/all/20261216053053.22756-6-denis@mfthesun.ru/
> [4] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-=
12313607@mail.sustech.edu.cn/
> [5] https://github.com/linuxhw/ACPI/tree/master/Notebook/HUAWEI/CREF-XX
>
> Thanks,
> Eren
>
