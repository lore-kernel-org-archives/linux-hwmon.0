Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438774;
	b=vsen4dLhg1WuXeT7qamE87YWNQYnkpFR9Zuff+0MjpnTaS/cBvBdiMOKo6MoaMPSNbMA
	 Ht3yjAwOahn+DsU/X3jSNxH4vtZ2AcuDHaS+WsCncvqpxeYWnk5f8LZ5ItbG17CZ9hFk2
	 djmvXjYH1LDdHpi6NzkAu7F3KPY1y+bQqLN/rO24ERk/fwelr8P+EVTlfRGfpB+oSpDgE
	 wuPnX3o5MAt/72ZyWnaWAxVAkvbIsMvLuLWGNTyZ+tJk5d1iCT+FMVsb4y6kRvRffhdyq
	 IYUYy24zppGSUFwbS2nmLOL/m/p5m0gm8kVlhEe0xDjZ+crb668f8ieLtGuuc/6tfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438774;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LS7qzKrcmrJGoKzAR2/xfKf7czAYS8WHKcOHkvCPej4=;
	b=TKCMVr0Nm6aw3m0wiPXhX3AxdcTms03ettXaNh1fP0LSFN6hicp5/bESKjxOlwA4nkUu
	 OQ0mVfwwl+8EyyHxd5pFUVcuDkJ77s2WTwzUIX6l0Bchb0smHF0U1bxKrEXPlAcw7H3VB
	 UH+SIRp9nW/UL0DDtwv41tg1jxYGokC+C9LG+neLjvxxIbCcp1ZbBucI7m6kYtmVT3ort
	 KTPGKq07nv35lhTLNLVvfbqAC7qbDiAts6zlxoUnR2WPeXtkm5SztW93ipvKjOcya9l3Q
	 z5Vq8YnNuKl4lIGuRRuPd5q6gvw5T5PlIfWECTDyPGeiH6naufDKfBvftXRHr7eCHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yI28gkH4;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C6C606A320
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 16:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C6C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yI28gkH4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797438761; x=1797697961;
	bh=LS7qzKrcmrJGoKzAR2/xfKf7czAYS8WHKcOHkvCPej4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yI28gkH4bM1EHgHOgtxHYEHnNjIXjat+UAYXs7Ex3QWeRLxMS+eIG6Bil2GpX6Zta
	 LP9YInSGwncK5ixS2gtrYBParQzuORc0t0MCNe8JWBNX/qf0GGLOt4xxkjBSq1ySj8
	 5g9+SUCwsloDfJw/svg4Z0m8xaRDmvzoz3oVIlfZEZwGEMMj+OxJvSUM1+S/N2WI0z
	 SjBbhx3FcF0fk4t20dJ1C04KqbBh0/ieB9iDEb03w3BxPPkdzeceC/3BSAZNpqE+Op
	 i2RM3t9bPYPEi3/TlAVzuNGa004zTFcl5KH0brvPlQ2xWONNcGBdDa/p7CFaVrL2OM
	 Fy6courr9NG2w==
Date: Wed, 16 Dec 2026 16:32:36 +0000
To: Guenter Roeck <linux@roeck-us.net>
From: wizard28 <wiz28@protonmail.com>
Cc: Sergio Melas <sergiomelas@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3 15ALC6 Ub
Message-ID: <s8kKc2LsTlKFjGWKMBJzqPbo-EBHRrA2GT46HB3PClQZXO8lNR3mWG1Mq1j7jJ-L7_PCy_UzIHPQP5V1pxtJHKMY-pwnJosMbAGHopCWKNM=@protonmail.com>
In-Reply-To: <1cc7241f-959c-445a-9890-d76f0480e277@roeck-us.net>
References: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com> <1cc7241f-959c-445a-9890-d76f0480e277@roeck-us.net>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: a875e6db6a6dad5bb900bcdada1e32544928ce18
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

> I was hoping for a confirmation from Sergio, but today is the last day
> for me to accept patches for 7.4 (and for the upcoming commit window),
> so I am going to apply this patch now.

Thanks for applying this, Guenter.
