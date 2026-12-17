Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521404;
	b=jy4CDdLFpHeWxPtI/MlByya1YxLdQPWrmOQSoFXuDZrF3zH4opNPefq3s+IoHoAIjJ9+
	 exxyA0T8jXRzbG6OcNdX9EvlaKTFV2lSQZqU15zL5l2KhLVm9o5u+MA7HNik0SFvLvZ+C
	 NHyhzNFncyLxDtscotXaTyEzKHLbTaharMEDcYasIWOReRltxM8l1HVPvQYaKpbk1tJac
	 iZu3mONtqotGFMv8dnLhiIO3mgb7VRZnDtS8rQpiwzwOuPpgkSqC/VCWCqTpGXXpYvgxB
	 LQ3QBSxBB0XrE5pP700HDwqkO6uU4UuOpfePFfHGLYTi9GhPQGb8Z1zS+cE7eGe91Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZjNIAOu6ITI5gIwh5bZ91pdbs/TnqiQvIhAjarNaCTk=;
	b=SXiTQ2y72e//nKwWwxJPf5Ksr/hzxJwxMsYpOp135yEopmRCu8cxO50koeGXNym1crIV
	 SfZnmeOYtPHlWvZi7PWWU0FwCP3v8OseWyrGZ4NG+7zBS6+cJuPHwNLslvNsAmo2dg34P
	 xmPOb7BxJ1JWWyY3VHhjyzt7Te6HxaY1BU4wyQMCv8HlOEuhvtSvbTPw3jq6LJCjUvfz+
	 +au1lWWdPV/S33jUpcSyFI7ckwK9ML3VtoL9SH/fzdE3sXyBQVC0n7on6uUmNNqfsT5vd
	 aGOrobqJ0ZlfwFM8OQ6QSZWbm1Tzu2WLBaYle9MmGNI6p+wlUhd9nTGkIDg6Z7/PhIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+ZpYPe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAA4606A33F
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+ZpYPe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEFEA1F00AF1;
	Thu, 17 Dec 2026 15:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521403;
	bh=ZjNIAOu6ITI5gIwh5bZ91pdbs/TnqiQvIhAjarNaCTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+ZpYPe0CLMxIpdaVqZ2uFS+ZyTSlmJ3xGGzIoPSsNZitNoIJphIHmMY/NPCnultc
	 2dRYK36+DbWUOiVfRF63ZyEExmk/5LT52nlUmO+qEOj8xZXAmspW639sozFx2Bm1Ko
	 Ge+j3Wj0ii8oFqa3js9B3ezLWhKPo9MPm39tFNDcoy/eFvJZqu+cRnXWuB5OAEiW/k
	 H9/8as6msPKfvQQA0k7NnJYzkJZScg7G7sRm6wOTrhJeM0JBn4SL6Td3+9W//+KOtZ
	 V8uGh3IshjWDgs9gaq8j90vctOdN4QeDmfpC3m7Mx1I4e6RDlouTd4fFdkObPtVj1T
	 iKANqOl8NSNYA==
Message-ID: <sashiko-outbox-275575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] hwmon: (ds1621) convert to hwmon info API and
 add DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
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
Date: Thu, 17 Dec 2026 15:30:03 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, and 6: no issues found.
- Patch 3 ("hwmon: (ds1621) check I2C access errors"): 1 potential issue
  (1 Low)
- Patch 4 ("hwmon: (ds1621) wait for nonvolatile writes"): 1 potential
  issue (1 Low)
- Patch 5 ("hwmon: (ds1621) convert to hwmon info API and regmap"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ds1621-v1-=
v3-0-f56f685d27f4@qq.com
