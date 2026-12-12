Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100242;
	b=lrZJ96iRhzj0WLduObVkEF/b/y3OG+xZqiNfKXGmc/zSEnoJUWg68cKN3O8ReO5RPDat
	 mD5mQvpTaGi2x1pmKIyiftornOMVoqxhU9oXBl0iSJvaMUJ7agkUCee2CfNgZP+xKdn8R
	 FleJvNisl/08S7UD3ReCYsHFR8kI0EjD5ytnz9r/twcWbVue68tRNFt2OVO7vUnla4TUP
	 FfUTl+Kbl36rgFOAgMij2GxH1pdIcAFOrq3oUBhL2Wp+Xk1bdlzq02JGCwm8aKAx64EVt
	 iBCtvVu7twgF1xIMJvrjH+K1QD0jfYJRAfUfoVgZ1FQQS4ykOse54k6E7iB2dXxqnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PXgPYke63CeB5KT5feMOrn2yK0UKgS+cG2fhnQvF17Y=;
	b=RnN8G7xYiiAuStIeLTOzkIJG6rRdoCEwyt74WTihL1PYxXQmVc1QOcBLhuC0qZPwcJIy
	 lsELNtxku0W3IXiBKt3dR1h07/O3HPlVyP2oSt6mo9yMTIoohTt4dDzfTBMkrg9SeXrdh
	 6xTXQLDAKnegRQ7LtbP0KY5WTplilTFY9v3bO+7c5yV8n6l2F4w5dkVyXQEPoI/wVAE+W
	 gBTJLJk7EloYgMTknIV4sPwIS4nfEQiqsX369k4imNY1xaxWl+f+gtkCXrA8unMwwo1sa
	 rpuYcaeQUAHiFdngE3fFPc0eZzt12B3yZ2Th9bzEmMOe2TlGNkX7qWWc5cmCxwCeyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCE0ySEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B80606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 18:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCE0ySEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6976A1F00936;
	Sat, 12 Dec 2026 18:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100242;
	bh=PXgPYke63CeB5KT5feMOrn2yK0UKgS+cG2fhnQvF17Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCE0ySEuuRDmkToOy8TyXVk1vnDGGm7OzEHZBnFRa5bBZsxe2EdBJJBPhs74971GF
	 jUeFmAZ5qteSzZrOgO4k87r/dbbZ/xYty3uKiQlCcPuDQPSGsVsd2Sc9rVtP5opJTc
	 nZ+pBpmS/4LvLxgeqVJiShiWtao0r7z224SPFPGKeb3VEA9FeEhtvLIScTAgro7Z3r
	 akmuWpXbR9IzO/yHGL4qBaHMli9Pm6JniBUV+CMEAS+IxruOkdX3BcIC3O6zS9bCoC
	 vpLwXfSBW82pdg1YRUG1PTH888CRHw5eWJxweeeeMu/dEwEM+VgMTLpUmIW8mYYfcv
	 ni/+Aoqb6QN1Q==
Message-ID: <sashiko-outbox-265888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212180843.352993-1-denis@mfthesun.ru>
References: <20261212180843.352993-1-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 18:30:42 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180843.3529=
93-1-denis@mfthesun.ru
