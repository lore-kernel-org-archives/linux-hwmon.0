Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030100;
	b=E2swK6BxetZR4NvTDaIEtFAIbbkXe3EvaOHfQlobWXxj8TUjuohaa8b/H1BjcwM2dsqk
	 7YlwGnbemlVG5P+Fj/MTb1wXPiDz4akCK2POIhlNnqbIkh9JCXqFFi3HqJS1A507aeDav
	 S0PqS1PSNQ1yWcsz3FyJY4wxEQknVq8I3A1/qEn+FAYgIftsA6ykB2B3pe4s1LuSL3akQ
	 Ff77PZvpq12L4wJTkOVh7yKlf9QeIjC6NBMSJUhiKn7trpxWZPhHGtlddF1LsMkT0EcDk
	 92yL5fvebn15doa60xAC7ZGg8oSzxwV6elUveVCIZG3hAnof4eZrOlwHP/sz1idRW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1MA+XnC72Vaxfk4ggo8VLpYC7PGuN4HPrTT59JTsNY=;
	b=GrlsGjpNLr8PvoEpQz6ChzyLZMLvs5MC2TlVUIxUhVCXtkXc+j4BrniS9wuj/2o46zqT
	 Al39kerVrMIIxMW6bfPGcWuX24ZGFnbt3PIr3ncEPOEaokhULFfP6hQQeh+TrdrjlWAHl
	 bxtsigzp2khZkTCM0CPPG2edhii8m88oXwcie5If5X9X3c9R/iCplNse1wiJTc0xZt6AY
	 Zy4Len8PkUwb5TLAtYCFjCLmiVJ6NiH2OVWZnlKtZkeWAyhymO1H0rGfQ6Neh4/W6Zs5M
	 tHEyrNnD4uUNQrQ9Do5sEGpcxupGukUfR+hV7KiMXj+7EYaayhMPe4mWSozHh0OYgFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMFeNT04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E526606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 23:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMFeNT04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2ECE1F01562;
	Fri, 11 Dec 2026 23:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030099;
	bh=Z1MA+XnC72Vaxfk4ggo8VLpYC7PGuN4HPrTT59JTsNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TMFeNT04gQts6hVFbLovq2kxzQZcXx4MuRrbwL7x91iDdIuXwMtsmMA3WAcc6clms
	 ODJaLhW4zR86BEaOyHNH0cm/lOQBG9TeIirRMB550BY7GlKkwMOss3OwCrd9hQuKFS
	 f0R9AcZaiaPgh+xfIKpXz0JanktZx6Ktw4Y79JG3pYY/BTf0N0JKVtzcgQDCJS0Z8f
	 /w90HqPcOtGRAXAd29PJhNEc1HyXXk6OWMERFmsVKXwE2cdAQ3F0Es85ZSfnouomwe
	 iWkIGbPnZ1MkzIc6vElrK0mpvv0ORCWbGKfG4J0ETjDMwxcScEdBIYtgyu3pll2zF2
	 3XFiWtKK1vjLA==
Message-ID: <sashiko-outbox-264716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 23:01:39 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 1
  potential issue (1 Medium)
- Patch 4 ("platform/x86: huawei-wmi: add hwmon fan speed sensors"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223404.1134=
50-1-mfthesun@vivaldi.net
