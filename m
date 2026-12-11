Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980666;
	b=XuHq5gC/UNvYjG9GVED59pPDmOR/VObZ/4SMOg3rVH4mUyk5UaCopvuL4/y/2NXtyxme
	 AAc1XmTpq2ljIsH6ILHryEUJngP88RYNA27RBTSaGK/8yuTKDOok8jLcA9hDBKkouqvoh
	 E5tkvbisgpeKDz0ocn0PqwTj5eMLl7EiIwUPuxhQhKJtsJztOvySHoJb07NlY766kGG3X
	 PIRQRrc+EsiBgVNDvRLw4hSibDZaE0vy6UZJsW18ergzX+CHiOPN0eyJWg8bZscWMEGPL
	 J5zhKTxUk6hmiIVnWAdw/KaN3aNLL1blHYTsgDExs3ycZbJqMVg9tQCSt0uBun1hvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980666;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vwLMTQ+dXrHU6oMX7i5F4z8v2ZmCPLIgfTAHLH9eTYY=;
	b=XsjVgJ8q8Nh7EdAPdig6uum2PDumcpbs1D0hRPOHKSb8CKMZq2dPWkSPnU+jSPpjJlHc
	 TL4Afq/UqoSOppNZtqRzhN3/pRqroCaFeD9rN5/WLWHB82W/7qgo57NQSsjKEvWQ3Upq5
	 PXevU34/yQFDq4pNu+De42Q2+nqpdlQlz/9ilMibv21S4YZQqlBF1/+bzqcjlrpZLydpf
	 UnmcUdTCMPu6BFTZRpNqjAi2mo9igTRcsu10pgs5pfPqWD6grcDWVFQNEmlc9+u6R2Lkn
	 iv2EFiZuFzR6slt6rwLfH+Zxcayjuhkx7pqeIXhFYh+QJXBxiqe8mweh7KjAEt4wlRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cuzRacYO;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0889606A32F
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0889606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cuzRacYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796980663; x=1797239863;
	bh=vwLMTQ+dXrHU6oMX7i5F4z8v2ZmCPLIgfTAHLH9eTYY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cuzRacYOhsyNBSqGyT7MEt63mFIKubJWXwT2IrFZMzty42Wf900YavGrQJr9KwR8S
	 tY4spGN+MIhbO5Xz1O2gPzAu1AGl4uUOGBZ5Rmr7JqOMWV3VkVtASJyZfr1q5VpouQ
	 6fkQeKPa8HCxj5IStMpibP0LyZMQnGjyJoO/a0X4EKy3+d1mNxYkNckQLZiJUkSuDD
	 03pVarT1GYULLuyVZIi1k1EoIvRiqxEUXdmoFkZl10tD5MF9TL+3Ur8IQzjkDCDs0p
	 xkXlCIUh/UcH5r021hbZP/I+unMx4eao4szmRR4p8c9eYRIEnx6nnGDxGHX1u/5rcl
	 eET5PA63CXGAQ==
Date: Fri, 11 Dec 2026 09:17:37 +0000
To: Denis Yakovlev <mfthesun@vivaldi.net>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Message-ID: <Gu_DmyqhmfnERRuJ2SwNCaHUwZW03BUB62Gn1RizLNuCQgYphLDCkvq82MSnOSpL1IZbPe3uRBqs7DxGE1IfRDO9INw6LbSw6h1vW94V9Fs=@protonmail.com>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 7fbd03636d2ee41696934be278b5519bfe14f7fa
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

Hi Denis,

Two notes on overlap with work that is already on the list, in case
it was missed. I have added Fuwei Xie to Cc.

Patch 5/5 (platform_profile) uses the same firmware interface as
Fuwei's series, which is now at v5:

  [PATCH v5 0/3] platform/x86: huawei-wmi: expose native firmware
  power profiles
  https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-1231=
3607@mail.sustech.edu.cn/

It uses the same 0x0E04/0x0F04 commands and the same Fn+P events
0x2a0/0x2a1, and it has been tested on a HONOR MagicBook Pro 14
(FMB-P) and a HUAWEI MateBook 16 (CREM-WXX9). It would be good to end
up with one implementation; a test of v5 on the DRA-XX would be useful
in that thread.

Patch 4/5 (hwmon): I have a similar \GFNS patch for huawei-wmi that I
have not posted yet, tested on a MateBook 16 (CREM-WXX9, BIOS 2.32).
There, \GFNS returns both EC fan speeds with the same argument layout
(fan index in byte 2, RPM in bytes 1-2), so the method is not specific
to HONOR models. My  version probes each fan index at probe time and
only exposes the ones that \GFNS accepts, which is what the Sashiko
review of 4/5 asks for. As that review also notes,
drivers/hwmon/honor-fmi.c already reads \GFNS on the FMI-XX, so it
would help to hear from Guenter and Ilpo where \GFNS fan reporting
should live before either version goes further.

I can test 4/5 on the MateBook 16 if that is  useful.

Thanks,
Eren

