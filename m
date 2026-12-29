Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513912;
	b=agbxdC4yURAh17ADAEvPc6JcPCJfTWI+qxgrVM4t1ZkO/uXv/Vi7+n0o93XI5umnbNq/
	 UUm71zdRBfDfBgSAYmaRwrJjfbpnpYvsymhHDEig+vORVDfz/M5fe9FKqtPYx/k59Zpzp
	 SvPq59uecp4LnV1UmhSWQATQN1/MfNjRqBys5TD9ojmGbDV/+pX5v+B/zaAOs6JCVhR8J
	 MZLmVjT6eQsmPvTkif62Ar0jmI+kQOh/PH1UKc9LDQ4b8jLQBMd14BkXa65oHIMBB09ek
	 nQ9ZUoiCeRlTRgKBjhckvxA7hXFYGwGk2+hwaxTEgwTV8gM4tBwNBl5NgneFeQFcYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9I7HoyPa3znMp5DT9AxrhNZHfa9iJCw8ZcM9/cN5JzE=;
	b=3fO3P3/zagc5lNKQTDe2KFPiFA7fIeol1IQo49W26cXVzhwafua/EoKtwOSIxH1rYWDC
	 3KomMHvhs8Epu2IChAnOK5sGSGbO8w65WQK5UT8oPlKU8cll2Gz1C/OH3Uy1LFAa0x7U5
	 rygMlvyv/Tkm0fYCY4IXbYHaGsIsejVvvdrT64HwBmupXFXuEX/oZ25VjxG6t5cH5TsVV
	 S4Hag5a4i0FhKQGGXt+E+3gGPTxJwBBAJqwR1+UuCHLpJ0zSuhYH+vtBe6FTfWCmkgw81
	 0B9heWuRFallkuo4zh9lmZ5GAfDAJVh8IIKWam/bltEFDJvOG+q2lUwK7aO42tKD8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMy0NzVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445C606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 03:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMy0NzVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A401F000DA;
	Tue, 29 Dec 2026 03:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798513912;
	bh=9I7HoyPa3znMp5DT9AxrhNZHfa9iJCw8ZcM9/cN5JzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PMy0NzVvqrMIHsRnBD8zXWFGuQR9JvB3h91FaoEOJiNbQVuC3NYfsM7dmd9ZWcsy4
	 XSt4qm//G/FU5qEAG0A5DzX7RpqEdfnHUv2H2zRhpcNutL0tY+etnUO9KkR4X8yjFW
	 Mf9/x0Q4ikDMwNeoJJgv0JY0nyv+KWgp12CRZF50N9f/Bnq1nUr4TL9Q3v01rXlDuw
	 mgHdiIvrEqxeRKjBAU6VxmMbPXSWbgAIE/idt+qwt1eWtXrDNtYbRf/KmtZy6vcL7D
	 j5E3qAMq/SNYfK2sCbPEi1sBnkDvcaTiZDryq0ijb7cU1D2rlCh8YNcsUg5JmGIBKV
	 xO+in8LU6y91A==
Message-ID: <sashiko-outbox-291123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/2] Support autoloading for hp-wmi-sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229025814.443870-1-W_Armin@gmx.de>
References: <20261229025814.443870-1-W_Armin@gmx.de>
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
Date: Tue, 29 Dec 2026 03:11:51 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("platform/x86: hp-wmi: Rework event handling"): 5 potential
  issues (1 Medium, 4 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229025814.4438=
70-1-W_Armin@gmx.de
