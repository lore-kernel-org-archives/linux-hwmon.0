Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070361;
	b=0pdj37gmxxNBF33jzxziLln+LPXjaQvGAKty9tSUmH+D6JkF9xkNUlBWGgzjH36rmXeQ
	 FkLlJbyBmrLq2AjQ2NaqGwSDh+ILMDGuICeNO/D8yj5kiLtREj/h36XA0hqs9RcwWBgCm
	 xoMWxylLjNJ64UEvdiq2UQSj0l62Lkpv0PQSpytW57QWEisK9v99PXYTfnF3FOMtncNvQ
	 BQGfoG+B2IDb3Lg8O+ryQ2/Xjd/1VnHdd4NBtR3xI4FrZUX6OvGhRzyszvs2PTgwMutWe
	 ZkKq+Yw/zLsVq2+kaf2sOMD6ryuwgulk6lcPjhVSX3urT4s5us+sxP3HWVShmqW5NtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1eZ7IKNJSDG/upv2BRb6/p09GPLTVh7gNjG0OcPGEAE=;
	b=vy7bwXc9l57Yb/5Pfw+BfBu2QsfEC8h0ZCpVRlhCVgDL3Ja7TnMilZcEt4K4OAM34z4v
	 7SPJPzLfOkl0qD8Tnem2kksVJ+EMbDVZvRgY5XWfK6Kqp6tb0txCaL7R9TSNngSIKCxIz
	 Hchvcy6m93w7a3IsF7T/1DkW1YWoOLNpHj03VoeT0YIlg3JG/X3wENbe0HCST7W+zJ4et
	 VERFy09v6hzBXqNsu0uhX8KGw8Uf/PBTKKlbNcdzJ3Lh69lKvu/efIpamLOxzKrTXdTFA
	 OVmvL0JpL3NhiyrtmG+733AvsG5+27E3XN1g33BaW8T1KFdKOPjim6PDZk4x7AN5/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyYILN61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE0606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 20:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyYILN61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7B11F00924;
	Mon, 30 Nov 2026 20:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070360;
	bh=1eZ7IKNJSDG/upv2BRb6/p09GPLTVh7gNjG0OcPGEAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jyYILN61y/YDPO98ui3PfZJjb35KFYecR8LzTFc5XJIIY96kyCGgrdi6SXX9EJEEp
	 W3K56nQyBwmavigINFrTQnksKpN3XYnQOZM2eDtZih6aX4StNuHKsqxIl/kg8WnFl0
	 A/XDC0yv1zLqEK3mCi4AOWxbPS1CQUZsFoN54FKxy0pwQ8xoEFOHZMnZIhxOw0Dl6H
	 di14mYTHpeeBdAypDRTLWWDoONmAclNhhzAHM9Zx6jTf8wOaRr5zNwMd61XDOZxPYf
	 U7qpkp4SBFiCee/rTD7EkRDMHuG8/ey2nt6XvJ6p1RZilR7jlpM9xDht6qupdbBpkR
	 xo5uF+t1r4PXA==
Message-ID: <sashiko-outbox-241955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] regmap: Fix bus context frees on init failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
References: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 20:26:00 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-regmap-dev=
m-ctx-v1-0-cfabbeaadee8@gmail.com
