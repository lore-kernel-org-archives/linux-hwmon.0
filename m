Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493922;
	b=UIwvdptkYtnVWfXaNvm830pnwomM84uEAKnzmukZ/NguuFYWBf10k+bJ9vlO+9xB3tC0
	 QHDSz61MPWt/X5zMDIVx//v7LP4NvelhQZ2Rak8afDVj6bWG2syH81JxVVJonKLOshRPG
	 NfvNWVtW79IqltvHJEAPHZdDvSLAF10QSJYTa+SQU9rnMAQJlM+qsbGm+hkMXR1WfI2XM
	 dzt/mAafiUm4A1WHAKvuZ61E4oDc8rML73roWAT+5XiWMMYCeyvQTXw/2xoC/KReL1zn4
	 2U3ijifWHJxf+xbCFjuJ7lCcL6tbtqTUaNSgZ37zO1bQouBGzk+MVV2UOOob9ik8+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XKJIL1BcXOOLGHm8wdF6XHtJ8r2kc2t2Vg3JcyYyUyM=;
	b=5eRXpxSDcRzK2UwuVFhK0v2WZFBhrZD4oF18vKFwd5XRS/Vi92cCKDQ7oO0F6EHWRmLy
	 xzbkSPLwtUNjsHW9BagMDwZct1pMbXyRRlb3xoNhDUcCp2zRRWQXpzjWYGhw1rcgvJ5iR
	 SUf7JM1FoP5WXp58upHdpsmdM0dY1nLuDCdl/WJfKyNm8jhNOnLTYlmtEgGgtCaBLkZYW
	 v4Wuutbo0LAVyvVRO2YspxVxNwcz+Qi+d8ATGqVH1FAdB8BxcG5+tr11WziEtlJY73Hxz
	 JFSQaxbPEmeOpSOCIzkJhJr6rG0gnjYgLqU28+uOhyOp2eeKDkG3aORyksuHIseAXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBwWUT2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1113C606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBwWUT2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B7E1F01565;
	Thu, 17 Dec 2026 07:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493921;
	bh=XKJIL1BcXOOLGHm8wdF6XHtJ8r2kc2t2Vg3JcyYyUyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nBwWUT2SFVuaAqk/5jk1UbF4CZ/H1B3zWzXfefnEon8BeEWe57NqIpicO2PqNkkz3
	 mdtFZmb3JkFAtGvStE39gyOLQu7Kkd4p64t5+L6gb/x81MICi+Q7SQ/Lji7qfobLYE
	 4IPnaxEryWzAJiFMmKtwX7AkYWN2SobpeKqdIB2mGwcfoh616DkCnO9ZvjYq8FPt/0
	 imkkqb5k4AP2+KDK5GafRbHZImw4+54vBGlpueaYFdcDuJXwAeB12XuY3HJ8g/Ei92
	 pePXJQqBV+LeZ8TjVxtFyO1e4SZe6hajrHTKOTHk5q4IquqBgzaxRHarN1Nlx7GP1R
	 mIPPvaoQ+A5Tw==
Message-ID: <sashiko-outbox-274734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] hwmon: (nct6683) Convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261217074242.189824-1-killallthehumans@gmail.com>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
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
Date: Thu, 17 Dec 2026 07:52:01 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217074242.1898=
24-1-killallthehumans@gmail.com
