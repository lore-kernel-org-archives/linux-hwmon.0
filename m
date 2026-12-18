Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578127;
	b=fCgRScGcwTO6Ul/V2TW+7UeLSAzLxwm4sxoRNz/Y+l7exSrD7zcdVcgGG0T0rLVq40Ke
	 2L1s+nESGEiSiskv7HzczvrYmLxcCswjGgwlnHnET9WRcmCm+sm3Uc9t8kfIIw2HtOhy7
	 Yi/bKSjjRtN05fhfPVmAuO/E27BV8RT02xYwl75r8IFw0TeLRYlihgAsDos5zvneTlo15
	 SDUGW+U864G8+8kGdjtHFcubVydKQP2f/QZ0OE9qAl8c4aNsRNY0GZq1ZcfnRmwN8nDw5
	 i1zVv+5e2vsig3KEOSLY0zHAfjJXLch+0ikE+DYAN/JW43fVfneR36+Ox5+v3hu2oGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r5r8PePAoqJ0WWCmsEyzAuFEVdueqeX8oyfWWDamPV0=;
	b=i+yqm4ZJjmTTQKWMxu78t2AhXylVEClDjBTR3reNyfPJLGXm+ZGQIngo7//pL0k/znzC
	 lkVPd0Y66xFsJuVr0iOvDY1Ag3JvhNj20JJZnf9d9FPuMl/zc4NYvz6Mc/2oas7Kpd1P6
	 Oke9OIJkaV7FvoP0WaoGbT8KbRSE0m8nIpQW8g4em7ZFYfRkzFjvNF4sl75gyVYIRX8LY
	 +iFRoaLAq/RDq7kbqhHxFU2SwxhgKq6kcovJHBq+8uLDFGit+f2yHQrMkYVZCk6GIKZJ4
	 xbDJyrohYz9TDaHMWS9ZuwM48tu359qKmpJha+R/CYozNlRYQvs66c+8Y/wttEPd1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bta1xB/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF6A606A32F
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bta1xB/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C3A1F000DA;
	Fri, 18 Dec 2026 07:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578127;
	bh=r5r8PePAoqJ0WWCmsEyzAuFEVdueqeX8oyfWWDamPV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bta1xB/PmPre8cG5HTga17ivLHon+oghw897SOnq/jGc15HCAJ3z4yH7V0vHSrZ3u
	 PG5GjzbaDMgg70zzO6Lj7aLKm4AsBKsdEHYwYoBSNFIWGeArkb+vPs6IKvc/e7qw8x
	 jbfYRYUYx5GYoAOcKFssZPs4XDqD9xyDbKrKJFlGvwVndsn5oGDRoBVYi+0LL1idFl
	 zJSOB/Ph2rqrqHtOxFK+Z0uxRyc9fJG9Chw8LFFw2onfj1ln/euK4DZT8MsQt2xrEt
	 GEyIHoD04dKRodtnlAbdy9LdQ8YkKmLnycye2gg76HV+7mqUtBCaY4YvLtJOkHsXiJ
	 G8wqGtkTZFTUA==
Message-ID: <sashiko-outbox-276888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] hwmon: (pmbus) Select page 0 before reading
 registers on probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Korn" <akorn@google.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797575971.git.akorn@google.com>
References: <cover.1797575971.git.akorn@google.com>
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
Date: Fri, 18 Dec 2026 07:15:26 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: (fsp-3y) Mark pages as virtual and route all..."): 1
  potential issue (1 Medium)
- Patch 3 ("hwmon: (pmbus/core) Select page 0 before reading reg..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797575971.gi=
t.akorn@google.com
