Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404769;
	b=0wJRAaSHUPmfeFTs2k5pLO/vtThIsijkPG+Q64QwRnF+qrfEqyvwLJIZE4e8UeLuG47G
	 CWHpyP3o1CWYJ0nJPI4BA04QCAqY3hMa4qqJSU6c3qPw3sB32sTKqRi8xJrV8/SPFziu9
	 nWHJFnKG74hNpXUqpMV1FE3y7qYeRBQtDfDpGf0+zRyyJ9okbadq2liDtA1wQIevRq2I4
	 fRbyQQ7BZfc5m177c6vV1+aGnCC54QXYHAxnQG3ZeM+SR2SQvtBfmToyUVCRYaOT9hull
	 uq9CSHtiUHWodniRjqKkR31h4z2y6cmEnITmmZEtR8QF0nwPx/BYdFg87fo3buEd6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404769;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fc39GQr/sgYRjSzVZGO30czH9dh/xS9elsOYv1MMIHI=;
	b=XFBkdZvXXdDU/V+depmgeMcpQAJRurH6E6ElmVO682Nb2Bu+OF8nL4cgufvO20JNowwN
	 NHUS8AJ0Ief/Io8TDOngjsnEQO8kj1GteY7LSJyO1zjGjx5AM0RpqR7wF/kBgh3J8sKq3
	 HIVKhMDS++lBwYIj5180eS25tutVS+m9T3ujQVOlxUwlxzr+sLZOVcXVCQaoM0onjOmnK
	 XqYlFsjEh3FmSGXbTCSvrs7ls8+5RLY/l4RWbRBgX/lAWVz0Fp5SSyjrtxRPv3ivDwTy9
	 CfHMbTZrheG2arimcbRPEN4kA78sAxHqS1syvYKsJzlj0do2luhUkZ9uhNpCEK8XV0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qLr3hZA6;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDB8606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 07:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qLr3hZA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797404765; x=1797663965;
	bh=Fc39GQr/sgYRjSzVZGO30czH9dh/xS9elsOYv1MMIHI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qLr3hZA6yd/03iYF48ueOvrUP5BcU+ZoJZ/ybm9wax4vMBZoDYBzHk8Gg8E9tLbS2
	 2UtAzj8HDABGzDOygQShlECaSD3l9KhWYQ9MkqFuClQxyx5btAkmH1Tq+rRs75c6aG
	 52Np9SnjlDwApFF5Y83LHQg7i0zW6UwC+gsktwLgNcmgOseXBtbzfjE7Dzfj+k5HhP
	 b2hYXgia+8NXAfFwrNrYYAsUPWgTLSkgURqmXuwQnHTs7jO45QxbpHXjDAe4awITaU
	 fZ076L/67hnbYvkC+O8sBHH2HDt3Zc5oj7oWjMtkKnNJrmtKlwbCYOXafz4T5XB7ni
	 Y7eQ/Qn0AWSTQ==
Date: Wed, 16 Dec 2026 07:06:00 +0000
To: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>, "12313607@mail.sustech.edu.cn" <12313607@mail.sustech.edu.cn>, "denis@mfthesun.ru" <denis@mfthesun.ru>, "cian.ruane1@gmail.com" <cian.ruane1@gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Message-ID: <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: abd01d72b0a6bdf83aa91d81552de2e292330b8b
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Christoph,

A few of these overlap with work already on the list, so some pointers
before you do a v2:

1/5: The symptom looks like the one  my charge-mode patch fixes on the
MateBook 16 (CREM-WXX9) [1]. There, the driver's 0/100 ends up as 0/0
in \SBTT, which puts the EC into charge mode 4 ("smart charge"). The EC
then ignores the thresholds, but \GBTT keeps returning the old ones. v2
writes through \SBCM in mode 1 instead and reports 0/100 when the EC is
in a mode that ignores the thresholds.

The CREF-XX ACPI dump on  linuxhw [5] has \GBCM/\SBCM too (same HWMI
functions and argument layout), but they go through a different EC
interface than on CREM, so I can't say whether v2 works there. It
doesn't need a DMI entry, so it should bind on your machine as is.
Could you give it a try? The raw \GBCM reply before and after
disabling the limit with the in-tree driver would help too (as root):

  echo 0x1603 > /sys/kernel/debug/huawei-wmi/arg
  cat /sys/kernel/debug/huawei-wmi/call

2/5: Cian Ruane's keyboard backlight patch for the MateBook X Pro uses
the same \GLIV/\SLIV commands and was applied to review-ilpo-next on
Dec 14 [2]. Your \GLIV returns the level in percent, though, so the
read side would need a per-model decode on top of it, plus your i8042
part. Your base predates that commit, so 2/5 needs a rebase either way.

3/5: For the \GFNS fan speeds, the honor-fmi hwmon driver has been the
route so far: Denis Yakovlev's series adds DRA-XX to it, with Guenter's
ack [3]. I tested it on CREM-WXX9 with an extra DMI entry, and CREF-XX
could be added there the same way.

4/5: Fuwei Xie's v5 [4], which  I co-developed, does the same
\GTUB/\STUB profile with capability detection instead of a DMI quirk,
and also handles 0x2a6 and re-reads the mode on resume. It has been
tested on CREM-WXX9, HONOR FMB-P and DRA-XX (Denis reported one issue
with mode 3 that still needs a fix). A test on CREF-XX would be very
welcome.

5/5 doesn't overlap with anything I know of.

[1] https://lore.kernel.org/all/20261214-huawei-wmi-charge-mode-v2-1-b8d474=
b25711@protonmail.com/
[2] https://lore.kernel.org/all/20261026131720.9885-1-cian.ruane1@gmail.com=
/
[3] https://lore.kernel.org/all/20261216053053.22756-6-denis@mfthesun.ru/
[4] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-12=
313607@mail.sustech.edu.cn/
[5] https://github.com/linuxhw/ACPI/tree/master/Notebook/HUAWEI/CREF-XX

Thanks,
Eren

