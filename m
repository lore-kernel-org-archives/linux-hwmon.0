Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170043;
	b=MQ+W/cVDmshk1bnrLdLN3MUA4G02uwl+ZNOfw0bHMqIjM3UvDjCfYJQ/piOQVoqXQQHq
	 U2nz+OF9iOjylTx3X37yJTQKgORT+0C072NZcUPkbO/cYR2Su0JdUPbCL8ZOrsGqNNAAE
	 cOveGniV267FDI49vlJRegIT3NiEIHTVORe+UaZh6pzEimIjg6Cmm6GTCKoOmoWV3ysTp
	 gilASz9vyGO6YxfYuN5+eCaKUgnBHvnVd0lFb2Ih4MItTPMz47AIZG81jzIQuOZJtA/6C
	 1YyhDhs/CtkJ+Oh1MXiJXeCxOYf7M/FoKVDDg5E1pejqA+7NIKan+FBucet1upgYe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vpYR56c9kt6elMFpz4AbZemKqcEV4sfcAyiHN0TqeW0=;
	b=eCr8zQzNOHA9q+FpmP3mW7trzYDGMTxrirDZM6YUNBj0YW2vauira8GvwrXMqXHjNAOV
	 Mt7B45l3wKXmV0+fKTFpIbPsDFVZ4H68J34uWBfe5zplO92zKbo9wVLXSyJ5OSoKDIR6Y
	 Ch/GHfdSXNWdEHPubpM6yX7pkriKtnVZjnJcmAuxLLsTf4TJMq8IVKz9oW6nZWLn7nplf
	 Yuf8igYd6mv/VZ1zwE7p+noIjS3hzBztj4OXZPM2caWkt/8sP1VQ0UwgAPZB/l0t+gm1q
	 2vxgTAmA631ZJypgg2ztQcIAoFz/aK+dOPEhAO6iaZRx0ZfEilGpzVkEjnHtSkMbgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqlvU5wD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1278606A31A
	for <linux-hwmon@vger.kernel.org>; Wed,  2 Dec 2026 00:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqlvU5wD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF401F00893;
	Wed,  2 Dec 2026 00:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796170043;
	bh=vpYR56c9kt6elMFpz4AbZemKqcEV4sfcAyiHN0TqeW0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XqlvU5wDfOzjiXA8QTZxbTcNyTHkJMoa2t7gK/XLI+RCAXzk0bzOwxDwawa2T7rNM
	 1/lLuUcp8KNDtvuJuLRZ1XbOECfLo/ZD7iLOR2mN2aTMiY0VGlhIoTqmRiCscZAqnk
	 4Q4CRhD844nd1RsnxpEu6PL24vXbqh0iGGNvqDxtq54pKP/Z0sbZBhThQXUFY2Fan4
	 bk9SNtV2En5Siva+fRYbX1QBKNPw8/QjVi3pwZWayHR8F/qqowpQmcdDPC7e2FRIBF
	 kBcLMhb4Sf6W0eXGInx2l0ZtxzQD6qAg9CKQC/S021sCZU9leIKjpupvzlom6dg8iE
	 4kJ9Il8DmYITQ==
Message-ID: <sashiko-outbox-244447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] hwmon: Add support for pmbus max20754 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261201235128.2800551-1-dghosh@juniper.net>
References: <20261201235128.2800551-1-dghosh@juniper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:07:22 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("hwmon: (max20751): Add support for MAX20754"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201235128.2800=
551-1-dghosh@juniper.net
