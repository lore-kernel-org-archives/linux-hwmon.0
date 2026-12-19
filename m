Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652411;
	b=y0FKKAr5DvKNQ2TB4ryF1cWFkeTOc0Vw9DG0sGQ5pZ4MoeEq2AV1lAAM7riohq6CNe3J
	 TVnGLeEREqTazeEGQejYpG9xbzm+zDE1YzTBOuYc/1aOGfq1jpUCTrNMd+lZ0mIVpUx4Z
	 3E52NE8Wp9bUD/EB4KiJjVWM0nLVj1OIH6/Fw+odSm6CuJ9BlY7EsM+IGUdrbbXWP6yRA
	 kTy/uy1FBbPfKtzW50pdQOZNME6yAuBldeyPzvmqOivrwCOlDPZqFu+j7Ab1JFY4DiCI/
	 fcM2vsc6sF7wBAzdjcyL7ut63AUIc2j4UP16CDr5x+Po1YLvrmPgJfayrjVdTSZ0OuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yL4afaiu260ael0v1B8fdICVNYSq48fgPW+g0qBwhPU=;
	b=ch4ipRTpPx1xIXQu4eDErLLYWzX1EC+L+FQDiFLip1IkGC5gqngkWgaBGj0lAELOhaRF
	 dsN2soD03Hdf8YPNbu7Vm9COueC9FrXFm+vmPiiKOHXpfr3nclmxgmsqWNpX+/u3yWURv
	 g6t1s3KcdECs1UglLkre6qbsQPG0G7S5ttemeA7X0UzLfNit4NTIkXqlZl9f61iUZQJD5
	 x0U6QhxnG4o2dGNJk+BxhYReeHb3WC66T57VJJ7kpibL9VW8cLlJxloKqQ2l75c6A4zCI
	 srYq46xOhcESVBOD06a+lGfEDbOYltIcRaML13rHYrBAl/0vHFCT1Ord3tm0/VY1UiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcOaQyiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99C4606A331
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcOaQyiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915671F000DA;
	Sat, 19 Dec 2026 03:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797652411;
	bh=yL4afaiu260ael0v1B8fdICVNYSq48fgPW+g0qBwhPU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KcOaQyiD5dUajgJqHqgQXYP9rRI8lqcCeEGUlxWobEx18t7Gvl5neluSSyClFUrfP
	 6fLuWS4Hs3kmr2ths+KDXpgN8rIynDbleQ+7954To9mvmVxG2nObAKbbGKYikDv8DB
	 fe27qiq6tddZlvLoSUaihbXncStMvR3auMR46c8vUhWEZHXkaZTkW6QpfjfrtdPUjX
	 DMNqs5l3igoXU+2hZM3pdpwG16n2sSJHL80EBeEe1Gg07LEGuokb7s4ksES7+ztPIa
	 9uywVPy1yte9+lfs73jZh/LGUtlDYbTmgLY5Fz+eIygoBJG3XGM9++4nARJmvu6S3O
	 y5ymbqoN7zQiA==
Message-ID: <sashiko-outbox-278965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] hwmon: Fix HWMON_C_PEC handling in core and
 max31827
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261219033939.4045643-1-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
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
Date: Sat, 19 Dec 2026 03:53:31 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("hwmon: (max31827) Use SMBus word transfers for regma..."): 1
  potential issue (1 Medium)
- Patch 2 ("hwmon: (max31827) Serialize temp1_resolution sysfs c..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219033939.4045=
643-1-linux@roeck-us.net
