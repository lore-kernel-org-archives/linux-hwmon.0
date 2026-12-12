Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103622;
	b=x8ndNYuBtn2pgVzaJuQJIvREzcfihhrJ1rTgzy5EgNv5AE77uF80FUnhHnjPJzD+DaVH
	 fQLyr8l3OfVvSXiUEVzHHJUIGjVMN1e2uCNCbkXFDsRx49yD57i/HGBlzk/QYY/F1xnJL
	 hWg2fowTf+7RHzcRCCu5u2y+7gTv1NB0tUojZD/3PWMFv3af51uMOtRnVde7pH922ySKa
	 ID5uJIQIQHNb39PEHO5HLPh9W+vv9kDIwhbJykBYz8CWUlNuHnMwos71GYdPLs+00myKk
	 zBCdgTjzvXhC7jALoo6mVEDLRM88CRj+gqnVJWT/p7pGsi7crnhDGg93L8C6+8X+qqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v4RwJHTK/31iZmffhdwDEuvsUfZY7T3Ds7fKgGpYyhA=;
	b=lFjee/WyLr3YHPyjYqX1NpbqDUUZhY5yUABcIy4X7DBk3JgvoUI+FYZKl+gc6D6rdkdh
	 GqbE6+6pwuHPDUSHRGMVBeKfUvUfIv5m+UvwzKNSHogKQ9JLnmcfqaLyKsm+h4Nut0c4r
	 ypfN+SovyVagEMNe/eceH5apSBypuJOiTTVJNJVbES3m0ubEB4jeqP35+hbO0hKy/Sa3J
	 Y8YJRSlH14/eazfuAXFJW1+7OryifwzHNwuDrfF1B8nsrl19HCBhet3FvjiQFsuM1RKi0
	 0YlH3H20qdGTdFpC9lPKd3nqdZCs2d07OBnA+TwifzdpHZN28AlEsU6mcj4gbF00Fxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvcqVgT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D441606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 19:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvcqVgT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D861F00936;
	Sat, 12 Dec 2026 19:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103621;
	bh=v4RwJHTK/31iZmffhdwDEuvsUfZY7T3Ds7fKgGpYyhA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cvcqVgT7pPPSEivRzej8sTVLAzqwhDabQVPmJdNnENL7gs9Qf26KMgXmK0Myf+2QT
	 pkxIX5g6z6t2+J/yUqZQqfXHGxS6BH81/hHjIEpTc2YeCzZZD0371SgSQrTmJltymA
	 07XMCxk3tSlH4bYPr7aYcpDy85QjzqVJEd1JMjptS4wT/DgYRMOdzs2oUmpxdbvq+f
	 WUgt43uySc6Y/Aolt+9RY/OMylCeSt7kxBnkpiHlJ01dnc0GvFQge98rFh5UR9bEgt
	 /iEMbwHB3hYEk4Ejz3CVVeZkus7I7C/QtDQNybqLQFF/CjvfjjNDNjleUrWkXWL+Oe
	 wNPlDXfGizwwQ==
Message-ID: <sashiko-outbox-265960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212190600.370177-1-denis@mfthesun.ru>
References: <20261212190600.370177-1-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 19:27:01 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212190600.3701=
77-1-denis@mfthesun.ru
