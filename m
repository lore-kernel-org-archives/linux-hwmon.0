Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288666;
	b=GNs2/4k9IiqB+VW0K8YHYTygYguQQQnDPxO0/uUHnkNOXCG3XR9TcEWrVod1h7tbyc7/
	 mgcZH/PpD5HffPuAH2A4PuYo1jxEkQ9bzvEpdnKSmBrjHpyuhO+1bzP3M7awaidij9SuQ
	 HHTweyUgKWTcs1CXdr6+JRF5st1fELGXFXBYkaZ9XlroGflluG+R1NmNnGrjOBozl2msn
	 DcNMdCb7Iw25w9y4mzYeldST0sjTHyip9djWkEltT/+/Wuj1gfly6e5D069yiYkE3+P8c
	 2CN+PREFIyOzbNFzvYiTvq8oyNPqAOGhV8bneSY+VfC/xfNcMy3i9QtlxSNUUHBtfvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QfABj/FAxva4c8ecZcOjN0ZBFCyRYYFc8h7RSfP0Qm8=;
	b=rjJu8+Jc0TBkwUwuLt9a5r9oprwBLAgzkbijM8rp4aEZj+jqobG2AUUWo3IuWkFQixHj
	 dEi5REyN/6IBDEZnujcClE2i8oCchWssk1tsoOgacB6nxKfHmBkb2O/49wMQ1+QAca87M
	 8ZklpsHb+SDJVpUtGUWYoXhnw8AzQy2Mydt5JXNCUIRaGiopD6u6PUasD/Ca5/hWG/t66
	 HYiosVc3dAzhLd3dOf6/PX+mQt60pltEftZxof8DZ+lzX7xnVuZb6u0y1ygXTnMIfuQiM
	 2RW4b4Lj7kptl3Ryki2hQ7eOhflIg3o3Tw4k5cvV9xCdd+RG0TOv5duoldl8AKlX0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+lYxm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B50606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 22:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+lYxm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BAFA1F01564;
	Mon, 14 Dec 2026 22:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288666;
	bh=QfABj/FAxva4c8ecZcOjN0ZBFCyRYYFc8h7RSfP0Qm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=di+lYxm0lg6R1OXFeTr07+cAT+SMifM5cpUOkSp9fpQMdncVXRPoA2GRkl8tALTa4
	 qjBIZRbPKfSJk+oMCYR49yL3Vv/miU9iNjOOYFgcHWiqyg2nyocdZRF7rbSGlkSlCJ
	 y2aOw/5ABCTA6095KWZ4Agpoq3w3632SXs/VXSmKKnQc6QpW85UMiIk5mpOPfZalqf
	 eMAitzCAdhcq5xBoieAfbhl0ko+kSZuwERS04DUvbG8fyZ01HlX0Z0bsDOGAa8rG92
	 OqedcGHkDLbU+wzB2cCrFGuglcCknGLndVHw/L+d7Wu8at8bR55aA79ej8PoI9WfpD
	 G9cfLgGGDEj1A==
Message-ID: <sashiko-outbox-269582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/23] hwmon: (npcm750-pwm-fan) Fix bugs, clean up,
 and enable context analysis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bart Van Assche" <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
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
Date: Mon, 14 Dec 2026 22:51:06 +0000

Sashiko has reviewed this 23-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797287344.gi=
t.bvanassche@acm.org
