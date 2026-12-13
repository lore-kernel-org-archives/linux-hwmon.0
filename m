Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161940;
	b=aGi1u0d3eB+OIOB0nF3rIcuWTNpJtrFsaDXm4nEkPys4mkP0IBb0DoDM1m+Wwmo0nyYS
	 Fd9qPsKpkzGVcdq/VXKsLoGsNK9G0BKfwcsZ1c0bkrztnUPVw6KtY2o8ThC2FA4qZxP+5
	 1MgcYhSEwko4ZpZmdvd+T8mFf+i8DqYx5+YWyDPHKfxIEwaZTwCrokusbfFKUrxj/hWO8
	 KXc9hRDoaobit7TGz624/5SNBBRldxv26XQQVznZWsMVcGn/cQPOuillQmc/2feKS730x
	 RA0wWv7plo40W0SnZmOM6z9GjepC8BbTyJT7MDxkMlO0YIHXL4t2K3jkxZwlAyxkNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1G2hEbH6cPKEw02vBtK7oTggfjYi8aGLANIILZ1bn1o=;
	b=d6gtmRv0K7AoO1W0ZPXZcXdnneIGnoMcjxHWfm7uhL6gRX3uXoOl4pH8EXFhuuMKr/yT
	 BS3fXC5CfS0zdU29npyoGx0ywdzcvTXYi8jNENaXoJeOFfhUxVQV98BisXicaB4ojUYWU
	 xY5nywD/cMxVryfDX/UeZIj+tRnZ+g8p0WfqiOr7MgjX0bGwXYvuQi9uGwugYbn4NHLHd
	 47kgQbr9eRZOcqfRx4yetJkprw2XW8YTtd3MWD25TsurD6iU9/zX4CjaXvoXKE5PdHJCq
	 BqPk7kyxM6gAPLu6si0k0r8QkM0JwojFAhJYqKbF3oAJgFtQnb00f+OoG1i6JXB+Jng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYzEbmu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B712606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 11:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYzEbmu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D428E1F00936;
	Sun, 13 Dec 2026 11:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161939;
	bh=1G2hEbH6cPKEw02vBtK7oTggfjYi8aGLANIILZ1bn1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hYzEbmu9p9rFXI/Ux4OM+31Eg+TZ+DgPu+bgvH2kCnHJ9mtbTK6Bl1kWsUziNqu5o
	 Y+0OzbDB9o0N2qiyEEpPIbi8uMEPcEg5bxBUEGfGwj6/RN1/WoeRNxF8paDUAcqpcG
	 XkHrml3lfYVejF2vR0D1eZfOrm+nsCctCpiXOVLBNHmXL4XrT7OYlnpXvJ1PsJ+Ghb
	 bGPDYa9NwxLkEc/rnoswNXfbTlHfZVfeR+iLKanErY/1rF5ZEJmvN7Yq+cwH/2fe57
	 7/G/V7O+bMLjU3oNZ45AtpLXHfVIurm7JVq5vrVbK+MA0M7OpNQr2g7E2KFpj2i9nh
	 S5u+tfMsSpgDg==
Message-ID: <sashiko-outbox-266724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] platform/x86: Support platform profiles on TIMI
 A29R (TM2127)
Reply-To: sashiko-reviews@lists.linux.dev
To: tsubaki39 <tsubakui39@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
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
Date: Sun, 13 Dec 2026 11:38:59 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-huaqin-hqw=
i-tm2127-v1-0-1b315d8dd4db@gmail.com
