using UnityEngine;
using System.Collections;

public class Enemy : MonoBehaviour
{
    bool fire;
    public GameObject projectile;
    void Start()
    {
        StartCoroutine(Wait());
    }

    // Update is called once per frame
    void Update()
    {
        if (fire)
        {
            Instantiate(projectile, transform.position + new Vector3(0,-0.5f,0), transform.rotation);
            fire = false;
            StartCoroutine(Wait());
        }
    }
    
    IEnumerator Wait()
    {
        yield return new WaitForSeconds(2);
        fire = true;
    }
}
