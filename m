Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453746;
	b=WLaIUM2WXJ0B3FzIOqXur4140zzJkHcYsGn3Obt+RtgLzuhfYCBGXQq82IimjEV/n8o2
	 TT3E/y5+LGH60nY4ryCIvJb5Wdn9067UZ9zganteY5l2DyyO8/SluuxPC2fhLbWWe3NJn
	 7UAAdhQteugpKPQ6XK6FYPjGXfagd3Lztc550RLHQbn3gesKEl3bJNKK5Ka7tvzhON6gQ
	 zpGQI7qUVnNYQhd+6eR2AwEvsef+PiDuchIBE1eAYbM5xZyOI9KjAcUFRj6Eg1pYEJUQe
	 bmHY7b/Yi6x+LQGTikYvpW1gt06Ud11HU7vYdtoxFTxSPULnpAr3zklJxARFQFAlWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JyaQNN4C0nJWcq4ZgdfaUpGDkEeBm2xrV7iL8YjdDxw=;
	b=Jd4MBD2CyBjaMXQJwbbSulknr9cC9gvRtr5bMlgaDDJ8CXUC6SXlduQzOkaEQT/IPUPH
	 j9cM5m9606us0AZIYjzaeROf2gS4hAR8x4NPqDSgBPN8mZZwaEx6vyuBipgNNxvOS5V4E
	 L3YZopn8WBV3jaHoHDumRda6LUBx6mvmweUXSwf/6kZPJX6tY7RvTaKCdijNBpV9b4NPk
	 0KHYe0V6pTjWJO7AaPgSqQQBR2StyIBplIzVO2Xsyk9OvXau+hbIZgOjV8qqiMkcTa62m
	 dnaIrbe7a+OLYYfgR00xk1E2ebTt/GxgHVctATr0r4ziLLCaREjE5pmyG3q1TqqeBuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENMQz6rQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AAF606A69D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENMQz6rQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF391F01565;
	Wed, 16 Dec 2026 20:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453745;
	bh=JyaQNN4C0nJWcq4ZgdfaUpGDkEeBm2xrV7iL8YjdDxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENMQz6rQ4O98h3BrguBeU3Ut6HakLQksQIHygOc+1mEccRqTYspQmtUt5fa2vNEbh
	 YMOKkRnJVb2sv6/P3klOMAv22uAnlCiHNgsgJBP1PWTjFPdFsdfAVfJT5zOXbrl4ek
	 6cs2NbWJHX5ci3ZOjsNSz9Qv10pdAhsYkBUCAUqKgsYjPrguHCvtTGTtSCLqhmwBM7
	 yX7FwwgWXHWNAV20FWtPy9DABuLospBjLZ8NUvGrrPShxUhR6GadfRllKnV/ryh8wV
	 dko3orKyY3uBpvXARjTG2EeZ0msPz2iBbUe6mJGyNq8DWZFijhPICDjSIYgESicIJP
	 z+VSbADhxiuHQ==
Message-ID: <sashiko-outbox-273846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] hwmon: (nct6683) Convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216203352.18448-1-killallthehumans@gmail.com>
References: <20261216203352.18448-1-killallthehumans@gmail.com>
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
Date: Wed, 16 Dec 2026 20:42:25 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("hwmon: (nct6683) Register pwm attributes through the..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216203352.1844=
8-1-killallthehumans@gmail.com
