Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070424;
	b=C5lFvDXZGH61s/uZ6BMpZN59tXy1PRwJxicBXnlGl1xxrCA4uqaVYoiLLGrNpiNzwaUq
	 nUULJmQ4RF2dW12P7Y+7X6vL42jlAkBY5iJcwJbI8WrnDnKmBgypBWUOtGMVKzCnCDdji
	 QQEJ1rNp/ih2aUQwOPRxbfL1U0LOETEabLGimt2iLV71k162uRC3xwsi8bzJgsjNoRgjd
	 f7IRTaF+blQzFzUyFEh26W+YhOvV2TNUrBBYesAnADCZgMksc6T6zj5/jCmXIRe2TtJSG
	 unwJWx2Mk1BxTVDkyLZSji97UKQjAjSDg9sHwixEhAr0igEq7wCLcpkW8e6aCnEJF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vrMDmR8zeWVmOPdxrtnTirRqP2DRzDCsUKlAcLJvM84=;
	b=1wdulSeB4fK5KHbVNrlqCy7HIa+fNRgE98Y2dj3X5qdOuIm1k2NuTTN5skUzUsEykqFo
	 Uhm0bOCjNri00d1hhh3VcfQ4CGvIJJZ08Ny4U59Vv0TPcVPVcAyA4yNK7ar1bamIXAJuY
	 rimwvh5IQ0PpgUrbyY4F7AtDGMtUrmJXNvRXT7Ktyx7RwPnHrFE7+FHWAjLaIEg8MIHYc
	 5f7Nl2OuntlzWunA2facCbvlNvFWjvv1FH0Pvm9DWMpuk4Op9AdJGXCgoirh65aovyWUP
	 VRYPBfAjBqpWi3KPk6NqYpSlG49C//GfoBPiD7dYKrSDIox1LM7WB26KAqc0GuSl2xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBunuCIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55048606A31A;
	Mon, 30 Nov 2026 20:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBunuCIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0970C1F000C1;
	Mon, 30 Nov 2026 20:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070424;
	bh=vrMDmR8zeWVmOPdxrtnTirRqP2DRzDCsUKlAcLJvM84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SBunuCIs5Ae4AdAQ8UeRMCMWj4V266MFe6o/1eI3d5lFv8idMWYrpA0m84jG8oJ/n
	 JDne8F6I/85eGiN36aEIr2jx24iOF3QARymzPBSMPU8SJUoKwZ78s4h/lZIkMnqsAx
	 cjPjnuDVfIXzzranL9U8VSYBUT8Xhgc9FxXinwFRuVQwgKrcncAwedGm4wDuDsBXS4
	 2jdjUTuV8Rm+Cd3LUnXw26LWw8HqyHhe/kzxCVt5fORLM/aawg80P1GSxKf+u3vD41
	 Olfiu5cOeSw1hBLLAv3mZy8LU9ygbm43A1TDo5lgWu7aZhaixTMOT4hPH0o158k2NY
	 4ZazlHW8oDskg==
Message-ID: <sashiko-outbox-241957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] Introduce cros_ec power monitoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Balint" <dbalint@google.com>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
References: <20261130201635.3600292-1-dbalint@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 20:27:03 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130201635.3600=
292-1-dbalint@google.com
