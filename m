Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938377;
	b=UAaRZW+vdqxOGaN1EU1naVWfbEVI6fc5HAx1LbGIp8Hm/6NF/t4PFB5t0EaLaxLy2674
	 fR+aeY5D2MJC7sx0y2UA3j/LkCbTvqV5D2DyDcxICl3ItpsZaThwSOFXr8vJzIhRppzse
	 nZ9swSUCZpHHvBRGpj9UHmHAYzGWILRy9DjWzeilc40U3GBalqXTB/OFQOZCgC5Fod4zc
	 +Mjh3F2PFrabGC159yjDq7jgYMVIV3Tgn71UptcRrCPYT8fw4ssFFz6+zkuwGOaOCWgZk
	 oXaEo+7fH3GvIrrMJnDSal9Jl+kRlp4J3/OH/Bi8q4t2N9eLwayB7AtVIqMD89yxj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938377;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-MBO-RS-ID:X-MBO-RS-META:X-Rspamd-Queue-Id;
	bh=ODsAEA8WTg3k3u1kRHEm1oR6mYK+IA6+I69auy+NgPc=;
	b=auGsrzax8MOu9OkybFiwoC2RnmSwPkNgkwIEL/xB0Rbp1/TriRHqhn532AUo9YOGZ2RP
	 EfJH4JCReaJNWwpykmAjoNYz5BPsIioDhnTfScpCsUysauo8ZZIWSKYMrE+PPviFUA+OL
	 lZMf3TlNWGRacgO3jzagZdBf0DMEvQ8KECrzBnmkf7V5tn1agETbqEpqjU1sEeUrYYRWk
	 Kf1wMZ1RKHcF92+D8VkzO8I4StfofvbFESZgnypdzOTqiez/+zvEFgoVm17SX6xfVo/Bo
	 4qVzaGcFByYTiVInr0i4VQDlrulU1Vn63/YvSya85J2+wH1uTDYNg+tC8nj60E9qnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=I92OwB8L;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58718606A326;
	Sun, 29 Nov 2026 07:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58718606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=I92OwB8L
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jcfNG405vzKmSj;
	Sun, 29 Nov 2026 08:46:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795938372;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ODsAEA8WTg3k3u1kRHEm1oR6mYK+IA6+I69auy+NgPc=;
	b=I92OwB8LMJhkpmL84Cut3HQ2yfc58mzqP7a5LgxL2Rmk7rOjyzMrbMsCkjnrXRr9piPGwL
	cE5pYn4TYRY+QLEJgusdPuTl8JCJX+IC3V/IHxa2ifCag4kMkfsJ9Ryd56k5nTKm6OBF6a
	gELrFjdWLH1uB5dht2o6w/bzhb2cgtNd4R6I8ZHFyFQEW1wgPSzOV4Ze4O4BChDN8Z4dFb
	hprHP33fE0mVUPlkaGkTEHrJIbR78gd9QvlNdv5N6mLEp5ZLzlq2BItII0c66KzbXp8VeW
	/M+48qu/2iRKDI2fvuxjz/cOC/FF0a2uj8RTnsVXkZtM3GhWdpE57kNsq7DIuw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of manuelebner@mailbox.org designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=manuelebner@mailbox.org
Message-ID: <6eca46c4a95b307860e2c49c1ba20a9935c1a8bb.camel@mailbox.org>
Subject: Re: [PATCH] docs: fix spelling mistakes
From: Manuel Ebner <manuelebner@mailbox.org>
To: Vaskar Kafle <vaskkaphle@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>, Guenter
 Roeck <linux@roeck-us.net>, fuse-devel@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 08:45:59 +0100
In-Reply-To: <179592910887.2222.8084251064997207106@gmail.com>
References: <179592910887.2222.8084251064997207106@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: bff89639c692c95c1b1
X-MBO-RS-META: 4pjot7dj7ubfhrwcfe44s88j83tk86c6
X-Rspamd-Queue-Id: 4jcfNG405vzKmSj

On Sun, 2026-11-29 at 05:11 +0000, Vaskar Kafle wrote:
> Fix three spelling mistakes found while reading the documentation:
> two in Documentation/filesystems/fuse/fuse-caches.rst and one in
> Documentation/hwmon/dell-smm-hwmon.rst.
>=20
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>

Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>

Thanks
 Manuel

> =C2=A0Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
> =C2=A0Documentation/hwmon/dell-smm-hwmon.rst=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 2 +-
> =C2=A02 files changed, 3 insertions(+), 3 deletions(-)
>=20
> [...]
