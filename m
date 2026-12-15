Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313509;
	b=tJ5yGoNc2gbkrmtZpUzAfwGBTW2kLW28/6vqbXPXTzGWsfJE6FVYc7QjasfJ/AGSkta/
	 RcbPFh3lkhwcKo2PxdVw6LlEy4gx9bAEwOwP9Ft8aYt7u+f+8phxY54nCRCkLkBVOLGSg
	 bjIn7qR9POEtaGqGcK8g7mkL4hTrp/xbljJVBfuPFK7yO+7tzoJgkvgtuQryEnNMzAkQk
	 Fky7wdJN9JnsFEQYzBFQ+P1oL6CoHCb8C9LSunJ+SoBbrGqgX28la+lzpzHCKRcAxAHHX
	 4eDuBFU8sU0GXT/tKB668b/QtbkxOyvJqbtCdgrRNUOCuUAL7a4wfaQxTshYYcgGsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EOev429JP/iWd+lW4m6fIiIqyAmYQynywOWcv+vwfNc=;
	b=IMIMqtzdHHhSbK8iOzIcQZwJUqfBGNmDjiXtXKE3lOazWY3MfeUsqj5KzDVQqgHpzNWi
	 gb2rRx9stImI2WGPndNd7uZeCz25R84zUJuRmzA7RUqxVA/dRMUl383a5y6WonNw/tmd2
	 8sWJA2po19AMTQFVp9B+Ltm1jLIzrLiqYu4aYbqDqWd8iwWoRaO9vgL06KRyhp79KWJZ7
	 4OsMnU/DR1nWoaORdUWqs6inYKP+BCuqRxiY370YWIFTg7zMZsWZZRNgmGjMJrp7UCVAw
	 8RMBQ+JTF+hBT852OH9wXdwcVnDthESV4OKpCqbSywjq0sBFfKumWX4M+H7JH1BtOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnfidiKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EA7606A32D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 05:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnfidiKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78551F01564;
	Tue, 15 Dec 2026 05:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797313508;
	bh=EOev429JP/iWd+lW4m6fIiIqyAmYQynywOWcv+vwfNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnfidiKh0wSAYj9aW796KirOyBI2lot7vzlqjw0xQIjA4A1Y5fxveebxqS1RiEwcS
	 A+QKSSgNOAvArUNbl7sG1jdBRX8IyGOucq9lwPQhZQb+ByVwIKNe0HspGXEHDeHstU
	 KI01wgUd/4agHDPi9+BOAwjrDK24B1zja1W2go5ME5n24bbPFt+fKf+57HAJWY7jsl
	 WI/bvs9g+EcAb4VPNvYqBLAO8uyvewetuCtaLBL3m9CxFm2P78qz97ZqebDbNrv/Nk
	 wAj2tCIX3RK/P0QcFcQbnq+GDVV1/sE/4iT1KJetwi5IVvceYGpkYvLOEDU1ILz4Vq
	 vZvH+6oMgyWEA==
Message-ID: <sashiko-outbox-270024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
References: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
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
Date: Tue, 15 Dec 2026 05:45:08 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: (ds1621) convert to hwmon info API and add DT..."): 7
  potential issues (3 Medium, 4 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ds1621-v1-=
v1-0-eefe242a5fb8@qq.com
