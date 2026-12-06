Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575478;
	b=KTvnvw1xf6742OlkeDzxpa2C2ix1QspIek7BnIVm1uK7ct7bdB+voKKz5hAIMIlJV0Cn
	 4Ub5SqcpcH+5NjQm2apJON9045mdpqpqBva2uy+DTjVY+gDK7rqWhRXHek4lzNP6lwpba
	 1/MdjIZD8fBqk5RZMpwfhoceKfhGOICmXmoJA+RnwEXAihsf9sAAjv1waTS1/seLYdpIb
	 QGJAAe4cBHJhncOc9Eejazhfr/aZLgKem2o9VHrfM3KG8GwtSF52TXr5RNvesPZKeDlLs
	 eYp536S25aF9U3HtSYQPxAqxnc6Cbt0zCVgT1uWBLWDSfiKCna8FwB46pWkJ+5kZ+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TLne3+Qxo1htrJgzFBUgJGJ1TVBxjQXXyNZRcWJer0I=;
	b=VBfxoDTo+K7ZsH0gImOytsbV38LxHvOUH5f3R/pbo9xJF1vN5TdbOrc+Jj5iFDNUBZt/
	 G9IZUXq7+eDT+dOIUb1LT/TlV++YG9QMbI7kePCoO+bPlcFAKO7A6O+43KFeR1SHpmEsf
	 JnS/V2mNiF1bBxKARQwzlXYQOBKXJhabpDMi/rGFnRI2WkSBukOBa7xdyDfC2GicU82Nf
	 97i6ZHh5XhZSTbQ9bpPzXGtG5bbhhNAIyIC6/ZLDbu4/fZkgCAOZ10xqrGTaLnBZlZ6IL
	 7a9dLNw/brhElfqEI9TgbaDACELIDwbl/m7yCfaxDj95kkUNNeZUrMgCHCcxYddggpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al3xBddw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C9E60A5BE2
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 16:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al3xBddw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5256A1F0181B;
	Sun,  6 Dec 2026 16:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575478;
	bh=TLne3+Qxo1htrJgzFBUgJGJ1TVBxjQXXyNZRcWJer0I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=al3xBddw8I3T0Jnt3XhznLfkLc21sO4G4YMmqaoLewV7L0Gq4MG6/kXMvsubST3/d
	 Yh4bUJOaWE9h6sK04U9BK2+nbiouWGxiwqhlxtbMAmZ1r1eiVCfSk6refA+5zXj1go
	 rlQ8cWFqlH8ggUOi8x+mzXZjX+uWiOHtDkU6CK+lw2HEVdfVPmshdTEFKMjlpdh3BD
	 N4zUeryr9GLNXsrg2rouvbd355pRwbvjBK7zItXgKQwzunc8rgXBm0PZtwL8HXJQ8A
	 yWFM7YlxQLYhpaLvLRtJ+6X/EaESovht8Nt894sii9nW7f1J7B8yG9JaLtAGwMZ4AV
	 eNpScFRXcBhsA==
Message-ID: <sashiko-outbox-252554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes
 with label property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruno Thomsen" <bruno.thomsen@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:44:37 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163717.1392=
4-1-bruno.thomsen@gmail.com
