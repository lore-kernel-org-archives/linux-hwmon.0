Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236771;
	b=jnhKiF3KVnLigetY3uQ3iYdZGBgVhm64iHwLaYDTmziUqaQHIexc+xsq8LzivPHkBSQf
	 MaBlFJLisfbPU7noXP3q7wC119zkeLlUCgRj7m3QxD+2mbvLaI49IQ8042AvS1YlBTSgV
	 EUIynm2k1/aQN8nqhryMh1q1xdBpzep6HP88D9PQj3rrnFvpB6LpMrTIFrb5n774H+FoR
	 SmXV9fEuGH7q9IlMYLtCbOfLVygfwSgd74EK3yRllahb7RVkt9qrd9IDVEguBiMeXFQj6
	 cn8z8TrZu9k9LkW7oA/UXhKUppUSy/i0NRfvOl4epTFV07cc5WjsW7uagw6Frfxhf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YZJAc1EPSMNKdVm5CJVZ1fAw+H5bKAs1GUsyaSCIYOk=;
	b=UP1b1mN0GiXXuy50XgWheLndl27T6d5zQNruN/O29D68+EgemfpiJHHjCCmPHU1iWEq4
	 ShaURpEpuoRS2NMpzU0ML8uMjzyI6M7Z9lgDZu61RnklANeG9soN1k7ATOcWkMfdi0PfL
	 tFZhpU8aH8uSp4GNsxDoMLv9CPPbdk49wZ0vXbPB3AIsuplmeR+Gy3ntXdfHq6qgzS0gV
	 paNqpX82tG0eGcQuQXsT/TmHos7iuIfxclm4iYSZltP4E26I5CmE8NxtGgWT8riR3tzU/
	 rCrJuWsyzbD5ql99sYE4+gurdt65tEdHvc0ddom952FXxbb7R4YUkxlP0RIQtaSGTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al+T+xfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7D4606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al+T+xfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574AE1F01564;
	Mon, 14 Dec 2026 08:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236771;
	bh=YZJAc1EPSMNKdVm5CJVZ1fAw+H5bKAs1GUsyaSCIYOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=al+T+xfELt9HqscB9o82ywlgClW1cewNOZSO20axqxmRoATuTWEURySVzMhq1v2X8
	 SVpKonBvntEgI9ULwhu0eLQGIO5ZmJPtOUC7gs1lHCaloPl0IETwU0/EXrCglLOJpq
	 Vj+VFa2q5nCuNkYeUMzDjkG2ouHN8itR8DYSD8vEfy7plodFOIYKFliWuwitnsTpB7
	 qQPQ733z+0VmRJSnhYpOnXA4k8ho/GxlPzRQ44MCNHXoMBKVzX8MiAZ62+X4nCcu/r
	 ldCCxrokw1WrDZsbs4UTW5rUg5R7ZUw8gD5T9WKxScBl5VBDXANyglJy0h+3EEfMDA
	 9kQczbrRx1Z1Q==
Message-ID: <sashiko-outbox-268096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] platform/surface: Surface Book 3 thermal sensors
 and fans, DPTF battery data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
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
Date: Mon, 14 Dec 2026 08:26:10 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 3, 5, 6, and 8: no issues found.
- Patch 2 ("hwmon: surface_temp: Add support for the KIP thermal..."): 1
  potential issue (1 Medium)
- Patch 4 ("hwmon: surface_fan: Add support for the KIP fans"): 1
  potential issue (1 Low)
- Patch 7 ("power: supply: surface_battery: Add DPTF battery data"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-surface-sb=
3-dptf-v2-0-7d845d21032c@schellhasconsulting.de
